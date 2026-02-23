

import SwiftUI

struct LoginView: View {
    
    @EnvironmentObject var appState: AppState
    @State private var email = ""
    @State private var password = ""
    @State private var showRegister = false
    
    var body: some View {
        ZStack {
            
            // Fondo turquesa
            Color.pranaPrimary
                .ignoresSafeArea()
            
            
            VStack {
                
                Spacer()
                
                // Tarjeta blanca
                VStack(spacing: 110) {
                    
                    Text("Iniciar Sesión")
                        .font(.title)
                        .bold()
                        .padding(.top, 30)
                    
                    VStack(spacing: 15) {
                        
                        TextField("Correo electrónico", text: $email)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .frame(height: 55)
                            .cornerRadius(12)
                        
                        SecureField("Contraseña", text: $password)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .frame(height: 55)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 20)
                    
                    Button(action: {
                        if !email.isEmpty && !password.isEmpty {
                            appState.isLoggedIn = true
                        }
                    }) {
                        HStack {
                            Text("Entrar")
                                .bold()
                            Image(systemName: "arrow.right")
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.pranaPrimary)
                        .cornerRadius(15)
                    }
                    .padding(.horizontal, 50)
                    
                    Button("Crear Cuenta") {
                        showRegister = true
                    }
                    .foregroundColor(.pranaPrimary)
                    .padding(.bottom, 5)
                    
                    NavigationLink(
                        destination: RegisterView(),
                        isActive: $showRegister
                    ) {
                        EmptyView()
                    }
                }
                .background(Color.white)
                .cornerRadius(35)
                .shadow(radius: 20)
                .padding(.horizontal, 25)
                .padding(.vertical, 25)            }
        }
    }
}
