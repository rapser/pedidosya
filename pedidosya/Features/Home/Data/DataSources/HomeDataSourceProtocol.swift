import Foundation

protocol HomeDataSourceProtocol {
    func fetchBanners() async -> [BannerDTO]
    func fetchCategories() async -> [CategoryDTO]
    func fetchFeaturedStores() async -> [StoreDTO]
    func fetchStores(by categoryType: String) async -> [StoreDTO]
}
