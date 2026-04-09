import Foundation

// MARK: — UI Models
struct BannerUI: Identifiable, Hashable {
    let id: String
    let imageURL: String
    let title: String
    let subtitle: String
}

struct CategoryUI: Identifiable, Hashable {
    let id: String
    let name: String
    let imageName: String
    let type: String
}

struct StoreUI: Identifiable, Hashable {
    let id: String
    let name: String
    let imageURL: String
    let categoryType: String
    let rating: String
    let deliveryTime: String
    let deliveryFee: String
    let minOrder: String
    let isOpen: Bool
    var isFavorite: Bool = false
}

// MARK: — Home Mapper
struct HomeMapper {
    static func mapBanner(_ domain: Banner) -> BannerUI {
        BannerUI(id: domain.id, imageURL: domain.imageURL,
                 title: domain.title, subtitle: domain.subtitle)
    }

    static func mapCategory(_ domain: StoreCategory) -> CategoryUI {
        CategoryUI(id: domain.id, name: domain.name,
                   imageName: domain.imageName, type: domain.type)
    }

    static func mapStore(_ domain: Store, isFavorite: Bool = false) -> StoreUI {
        let fee = domain.deliveryFee == 0
            ? String(localized: "store.freeDelivery")
            : String(localized: "store.deliveryFee") + " $\(Int(domain.deliveryFee).formatted())"
        return StoreUI(
            id: domain.id,
            name: domain.name,
            imageURL: domain.imageURL,
            categoryType: domain.categoryType,
            rating: String(format: "%.1f", domain.rating),
            deliveryTime: "\(domain.deliveryTime) min",
            deliveryFee: fee,
            minOrder: "Mín. $\(Int(domain.minOrder).formatted())",
            isOpen: domain.isOpen,
            isFavorite: isFavorite
        )
    }
}
