import SwiftUI
import FirebaseAuth

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    @State private var isLoggedIn: Bool = false

    var body: some View {
        NavigationStack { // Asegúrate de usar NavigationStack
            ZStack {
                // Fondo con gradiente
                Image("LoginStyle2")
                    .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    Text("Bienvenido")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .bold()
                    Image(systemName: "person.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.white)
                    // Campos de texto personalizados
                    CustomTextField(icon: "envelope", placeholder: "Correo electrónico", text: $email, isSecure: false)
                    CustomTextField(icon: "lock", placeholder: "Contraseña", text: $password, isSecure: true)

                    // Botón con animación
                    Button(action: { login() }) {
                        CustomButton(title: "Iniciar Sesión", colors: [Color.blue, Color.purple])
                    }
                    .buttonStyle(ScaleButtonStyle())

                    // Link de registro
                    NavigationLink(destination: RegisterView()) {
                        Text("¿No tienes una cuenta? Regístrate")
                            .foregroundColor(.white)
                            .underline()
                    }
                }
                .padding()
                .alert(isPresented: $showAlert) {
                    Alert(title: Text("Aviso"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
                }
            }
            .navigationDestination(isPresented: $isLoggedIn) { HomeView() } // Mueve el navigationDestination aquí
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
