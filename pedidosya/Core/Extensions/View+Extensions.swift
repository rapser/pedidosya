import SwiftUI

// MARK: — Primary button style (PedidosYa orange)
struct PrimaryButtonStyle: ButtonStyle {
    var isLoading: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(AppFonts.button())
            .foregroundStyle(AppColors.textOnPrimary)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(AppColors.primaryOrange.opacity(configuration.isPressed ? 0.85 : 1))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

// MARK: — Secondary / outlined button style
struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(AppFonts.button())
            .foregroundStyle(AppColors.primaryOrange)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(AppColors.backgroundWhite)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(AppColors.primaryOrange, lineWidth: 1.5)
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

// MARK: — View helpers
extension View {
    func cardStyle(cornerRadius: CGFloat = 12) -> some View {
        self
            .background(AppColors.surfaceCard)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .shadow(color: .black.opacity(0.07), radius: 6, x: 0, y: 2)
    }

    func sectionHeaderStyle() -> some View {
        self
            .font(AppFonts.title3())
            .foregroundStyle(AppColors.textPrimary)
    }

    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),
                                        to: nil, from: nil, for: nil)
    }
}

// MARK: — Image safe named
extension Image {
    static func safeName(_ name: String, placeholder: String = "placeholder_category") -> Image {
        if UIImage(named: name) != nil {
            return Image(name)
        }
        return Image(systemName: "photo")
    }
}
