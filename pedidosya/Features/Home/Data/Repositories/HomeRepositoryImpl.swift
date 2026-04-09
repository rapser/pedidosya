import Foundation

final class HomeRepositoryImpl: HomeRepositoryProtocol {
    private let dataSource: HomeDataSourceProtocol

    init(dataSource: HomeDataSourceProtocol) {
        self.dataSource = dataSource
    }

    func fetchBanners() async -> [Banner] {
        await dataSource.fetchBanners().map {
            Banner(id: $0.id, imageURL: $0.imageURL, title: $0.title, subtitle: $0.subtitle)
        }
    }

    func fetchCategories() async -> [StoreCategory] {
        await dataSource.fetchCategories().map {
            StoreCategory(id: $0.id, name: $0.name, imageName: $0.imageName, type: $0.type)
        }
    }

    func fetchFeaturedStores() async -> [Store] {
        await dataSource.fetchFeaturedStores().map(HomeRepositoryImpl.mapStore)
    }

    func fetchStores(by categoryType: String) async -> [Store] {
        await dataSource.fetchStores(by: categoryType).map(HomeRepositoryImpl.mapStore)
    }

    private static func mapStore(_ dto: StoreDTO) -> Store {
        Store(
            id: dto.id,
            name: dto.name,
            imageURL: dto.imageURL,
            categoryType: dto.categoryType,
            rating: dto.rating,
            deliveryTime: dto.deliveryTime,
            deliveryFee: dto.deliveryFee,
            minOrder: dto.minOrder,
            isOpen: dto.isOpen
        )
    }
}
