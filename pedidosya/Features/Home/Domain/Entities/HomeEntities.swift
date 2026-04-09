import Foundation

// MARK: — Domain Entities

struct StoreCategory: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let imageName: String
    let type: String
}

struct Store: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let imageURL: String
    let categoryType: String
    let rating: Double
    let deliveryTime: Int
    let deliveryFee: Double
    let minOrder: Double
    let isOpen: Bool
}

struct Banner: Identifiable, Hashable, Sendable {
    let id: String
    let imageURL: String
    let title: String
    let subtitle: String
}
