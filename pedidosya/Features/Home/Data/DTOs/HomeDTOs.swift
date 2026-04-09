import Foundation

struct CategoryDTO: Decodable {
    let id: String
    let name: String
    let imageName: String
    let type: String
}

struct BannerDTO: Decodable {
    let id: String
    let imageURL: String
    let title: String
    let subtitle: String
}

struct StoreDTO: Decodable {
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
