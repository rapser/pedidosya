import Foundation

protocol HomeRepositoryProtocol {
    func fetchBanners() async -> [Banner]
    func fetchCategories() async -> [StoreCategory]
    func fetchFeaturedStores() async -> [Store]
    func fetchStores(by categoryType: String) async -> [Store]
}
