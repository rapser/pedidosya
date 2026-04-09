import SwiftUI

struct StoreCardView: View {
    let store: StoreUI
    var onFavoriteToggle: (() -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Cover image
            ZStack(alignment: .topTrailing) {
                RemoteImageView(url: store.imageURL, placeholderIcon: "storefront")
                    .frame(height: 120)

                if let toggle = onFavoriteToggle {
                    FavoriteButton(isFavorite: store.isFavorite, action: toggle)
                        .padding(8)
                }

                if !store.isOpen {
                    Color.black.opacity(0.45)
                        .overlay(
                            Text(String(localized: "store.closed"))
                                .font(AppFonts.caption().bold())
                                .foregroundStyle(.white)
                        )
                }
            }
            .frame(height: 120)
            .clipped()

            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(store.name)
                    .font(AppFonts.bodyMedium().bold())
                    .foregroundStyle(AppColors.textPrimary)
                    .lineLimit(1)

                HStack(spacing: 6) {
                    Label(store.rating, systemImage: "star.fill")
                        .font(AppFonts.caption())
                        .foregroundStyle(AppColors.warningYellow)

                    Text("·")
                        .foregroundStyle(AppColors.textDisabled)

                    Label(store.deliveryTime, systemImage: "clock")
                        .font(AppFonts.caption())
                        .foregroundStyle(AppColors.textSecondary)
                }

                Text(store.deliveryFee)
                    .font(AppFonts.caption())
                    .foregroundStyle(AppColors.textSecondary)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 10)
        }
        .cardStyle(cornerRadius: 14)
    }
}
