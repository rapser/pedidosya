import SwiftUI

struct FavoriteButton: View {
    let isFavorite: Bool
    let action: () -> Void
    @State private var bounced = false

    var body: some View {
        Button(action: {
            action()
            withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                bounced = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                bounced = false
            }
        }) {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(isFavorite ? AppColors.errorRed : AppColors.textOnPrimary)
                .frame(width: 34, height: 34)
                .background(isFavorite ? Color.white : Color.black.opacity(0.35))
                .clipShape(Circle())
                .scaleEffect(bounced ? 1.3 : 1.0)
        }
    }
}
