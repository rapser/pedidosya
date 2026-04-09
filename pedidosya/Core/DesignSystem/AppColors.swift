import SwiftUI

enum AppColors {
    // MARK: — Brand
    static let primaryOrange      = Color(hex: "#FF6900")
    static let primaryOrangeDark  = Color(hex: "#E55C00")
    static let primaryOrangeLight = Color(hex: "#FFF3EC")

    // MARK: — Backgrounds
    static let backgroundWhite = Color(hex: "#FFFFFF")
    static let backgroundGray  = Color(hex: "#F5F5F5")
    static let surfaceCard     = Color(hex: "#FFFFFF")

    // MARK: — Text
    static let textPrimary   = Color(hex: "#212121")
    static let textSecondary = Color(hex: "#757575")
    static let textDisabled  = Color(hex: "#BDBDBD")
    static let textOnPrimary = Color(hex: "#FFFFFF")

    // MARK: — Status
    static let successGreen   = Color(hex: "#00C853")
    static let warningYellow  = Color(hex: "#FFB300")
    static let errorRed       = Color(hex: "#D32F2F")

    // MARK: — UI
    static let divider  = Color(hex: "#E0E0E0")
    static let iconGray = Color(hex: "#9E9E9E")
}

// MARK: — Color(hex:) initializer
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:  (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:  (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:  (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red:     Double(r) / 255,
            green:   Double(g) / 255,
            blue:    Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
