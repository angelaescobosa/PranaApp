

import SwiftUI

struct RegisterView: View {
    
    @EnvironmentObject var appState: AppState
    
    @State private var name = ""
    @State private var email = ""
    @State private var birthDate = Date()
    @State private var password = ""
    
    var body: some View {
        ZStack {
            LinearGradient.pranaBackground
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Text("Crear Cuenta")
                    .font(.title)
                    .bold()
                
                TextField("Nombre completo", text: $name)
                    .padding()
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(15)
                    .shadow(radius: 3)

                TextField("Correo electrónico", text: $email)
                    .padding()
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(15)
                    .shadow(radius: 3)

                DatePicker("Fecha de nacimiento",
                           selection: $birthDate,
                           displayedComponents: .date)
                
                SecureField("Contraseña", text: $password)
                    .padding()
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(15)
                    .shadow(radius: 3)

                Button("Registrarse") {
                    if !name.isEmpty && !email.isEmpty && !password.isEmpty {
                        appState.isLoggedIn = true
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}
