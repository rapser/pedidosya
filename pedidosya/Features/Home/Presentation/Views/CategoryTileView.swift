import SwiftUI

struct CategoryTileView: View {
    let category: CategoryUI

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(AppColors.primaryOrangeLight)
                    .frame(width: 70, height: 70)

                Group {
                    if UIImage(named: category.imageName) != nil {
                        Image(category.imageName)
                            .resizable()
                            .scaledToFill()
                    } else {
                        Image(systemName: iconForType(category.type))
                            .resizable()
                            .scaledToFit()
                            .padding(14)
                            .foregroundStyle(AppColors.primaryOrange)
                    }
                }
                .frame(width: 70, height: 70)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            Text(category.name)
                .font(AppFonts.caption().bold())
                .foregroundStyle(AppColors.textPrimary)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .frame(width: 72)
        }
    }

    private func iconForType(_ type: String) -> String {
        switch type {
        case "restaurant": return "fork.knife"
        case "market":     return "cart.fill"
        case "pharmacy":   return "cross.fill"
        case "drinks":     return "cup.and.heat.waves.fill"
        case "desserts":   return "birthday.cake.fill"
        case "fastFood":   return "bag.fill"
        default:           return "storefront.fill"
        }
    }
}
