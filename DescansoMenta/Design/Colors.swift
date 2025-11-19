//
//  Colors.swift
//  DescansoMenta
//
//  Color palette for the app
//

import SwiftUI

extension Color {
    // Initialize from hex string
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }

    // App Color Palette
    static let mindfulPurple = Color(hex: "667eea")
    static let mindfulPink = Color(hex: "764ba2")
    static let mindfulBlue = Color(hex: "4facfe")
    static let mindfulLightPink = Color(hex: "f093fb")

    // Meditation colors
    static let meditationCalm = Color(hex: "a8edea")
    static let meditationDeep = Color(hex: "fed6e3")

    // Breathing colors
    static let breatheIn = Color(hex: "89f7fe")
    static let breatheOut = Color(hex: "66a6ff")

    // Accent colors
    static let accentGold = Color(hex: "f6d365")
    static let accentCoral = Color(hex: "fda085")

    // Semantic colors
    static let successGreen = Color(hex: "30cfd0")
    static let warningOrange = Color(hex: "ffa751")
}

// MARK: - Gradient Presets
struct AppGradients {
    static let primary = LinearGradient(
        colors: [Color.mindfulPurple, Color.mindfulPink],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let meditation = LinearGradient(
        colors: [Color.meditationCalm, Color.meditationDeep],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let breathing = LinearGradient(
        colors: [Color.breatheIn, Color.breatheOut],
        startPoint: .top,
        endPoint: .bottom
    )

    static let success = LinearGradient(
        colors: [Color.successGreen, Color.mindfulBlue],
        startPoint: .leading,
        endPoint: .trailing
    )

    static let sunset = LinearGradient(
        colors: [Color.accentGold, Color.accentCoral],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
