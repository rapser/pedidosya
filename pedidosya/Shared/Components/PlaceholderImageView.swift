import SwiftUI

struct PlaceholderImageView: View {
    var systemIcon: String = "photo"
    var iconColor: Color = AppColors.iconGray
    var backgroundColor: Color = AppColors.backgroundGray
    var cornerRadius: CGFloat = 8

    var body: some View {
        ZStack {
            backgroundColor
            Image(systemName: systemIcon)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .foregroundStyle(iconColor)
        }
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}
