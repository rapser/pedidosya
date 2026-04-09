import SwiftUI

struct ProductRowView: View {
    let product: ProductUI
    var justAdded: Bool = false
    let onAddToCart: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(AppFonts.bodyMedium().bold())
                    .foregroundStyle(product.isAvailable ? AppColors.textPrimary : AppColors.textDisabled)
                    .lineLimit(2)

                Text(product.description)
                    .font(AppFonts.caption())
                    .foregroundStyle(AppColors.textSecondary)
                    .lineLimit(2)

                Text(product.price)
                    .font(AppFonts.bodySmall().bold())
                    .foregroundStyle(AppColors.primaryOrange)
            }

            Spacer(minLength: 8)

            // Image + Add button
            ZStack(alignment: .bottomTrailing) {
                RemoteImageView(url: product.imageURL, placeholderIcon: "fork.knife")
                    .frame(width: 80, height: 80)

                if product.isAvailable {
                    Button(action: onAddToCart) {
                        Image(systemName: justAdded ? "checkmark" : "plus")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(AppColors.textOnPrimary)
                            .frame(width: 28, height: 28)
                            .background(justAdded ? AppColors.successGreen : AppColors.primaryOrange)
                            .clipShape(Circle())
                    }
                    .offset(x: 4, y: 4)
                    .animation(.spring(response: 0.3), value: justAdded)
                }
            }
            .frame(width: 80, height: 80)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(AppColors.surfaceCard)
        .opacity(product.isAvailable ? 1 : 0.5)
    }
}
