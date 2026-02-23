

import SwiftUI

struct SplashView: View {
    
    @State private var scale: CGFloat = 0.8
    @State private var opacity: Double = 0.5
    
    var body: some View {
        ZStack {
            
            Color.pranaPrimary
                .ignoresSafeArea()
            
            Image("pranaLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 220)
                .scaleEffect(scale)
                .opacity(opacity)
                .onAppear {
                    withAnimation(.easeIn(duration: 1.2)) {
                        scale = 1.0
                        opacity = 1.0
                    }
                }
        }
    }
}
