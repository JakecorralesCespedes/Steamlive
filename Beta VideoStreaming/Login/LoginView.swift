import SwiftUI
import FirebaseAuth

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    @State private var isLoggedIn: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                CustomTextField(placeholder: "Correo electrónico", text: $email, isSecure: false)
                CustomTextField(placeholder: "Contraseña", text: $password, isSecure: true)

                Button(action: {
                    login()
                }) {
                    CustomButton(title: "Iniciar Sesión", color: .blue)
                }

                NavigationLink(destination: RegisterView()) {
                    Text("¿No tienes una cuenta? Regístrate")
                        .foregroundColor(.blue)
                        .underline()
                }
            }
            .padding()
            .navigationTitle("Login")
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Aviso"),
                    message: Text(alertMessage),
                    dismissButton: .default(Text("OK"))
                )
            }
            .navigationDestination(isPresented: $isLoggedIn) {
                HomeView()
            }
        }
    }

    private func login() {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                alertMessage = "Error: \(error.localizedDescription)"
                showAlert = true
            } else {
                isLoggedIn = true
            }
        }
    }
}
