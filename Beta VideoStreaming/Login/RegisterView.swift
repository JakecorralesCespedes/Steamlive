//
//  RegisterView.swift
//  Beta VideoStreaming
//
//  Created by Jake Abdiel Corrales Cespedes on 2/25/25.
//
import SwiftUI
import FirebaseAuth

struct RegisterView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""

    var body: some View {
        ZStack {
            // Fondo con gradiente
            LinearGradient(
                gradient: Gradient(colors: [Color.green, Color.blue]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Registro")
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .bold()

                // Campos de texto personalizados
                CustomTextField(icon: "envelope", placeholder: "Correo electrónico", text: $email, isSecure: false)
                CustomTextField(icon: "lock", placeholder: "Contraseña", text: $password, isSecure: true)

                // Botón de registro con animación
                Button(action: { register() }) {
                    CustomButton(title: "Registrarse", colors: [Color.green, Color.blue])
                }
                .buttonStyle(ScaleButtonStyle())
            }
            .padding()
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Aviso"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
        }
    }

    private func register() {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                alertMessage = "Error: \(error.localizedDescription)"
                showAlert = true
            } else {
                alertMessage = "Registro exitoso. ¡Bienvenido!"
                showAlert = true
            }
        }
    }
}
