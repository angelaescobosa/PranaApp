//
//  PranaAppApp.swift
//  PranaApp
//
//  Created by Usuario Final on 11/02/26.
//

import SwiftUI

@main
struct PranaAppApp: App {
    
    @StateObject var appState = AppState()
    @State private var showSplash = true
    
    var body: some Scene {
        WindowGroup {
            
            if showSplash {
                SplashView()
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                showSplash = false
                            }
                        }
                    }
            } else {
                if appState.isLoggedIn {
                    ContentView()
                        .environmentObject(appState)
                } else {
                    LoginView()
                        .environmentObject(appState)
                }
            }
        }
    }
}
