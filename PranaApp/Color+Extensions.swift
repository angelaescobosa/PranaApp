

import SwiftUI

extension Color {
    static let pranaPrimary = Color(red: 28/255, green: 167/255, blue: 166/255)
}

extension LinearGradient {
    static let pranaBackground = LinearGradient(
        gradient: Gradient(colors: [
            Color.pranaPrimary.opacity(0.8),
            Color.pranaPrimary.opacity(0.4)
        ]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

