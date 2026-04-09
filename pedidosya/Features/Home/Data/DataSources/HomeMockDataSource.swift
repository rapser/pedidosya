import Foundation

final class HomeMockDataSource: HomeDataSourceProtocol {
    func fetchBanners() async -> [BannerDTO] {
        try? await Task.sleep(for: .milliseconds(400))
        return MockDataProvider.banners
    }

    func fetchCategories() async -> [CategoryDTO] {
        try? await Task.sleep(for: .milliseconds(300))
        return MockDataProvider.categories
    }

    func fetchFeaturedStores() async -> [StoreDTO] {
        try? await Task.sleep(for: .milliseconds(500))
        return MockDataProvider.stores
    }

    func fetchStores(by categoryType: String) async -> [StoreDTO] {
        try? await Task.sleep(for: .milliseconds(400))
        return MockDataProvider.stores.filter { $0.categoryType == categoryType }
    }
}
