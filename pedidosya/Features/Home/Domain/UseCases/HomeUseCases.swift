import Foundation

struct FetchBannersUseCase {
    private let repository: HomeRepositoryProtocol
    init(repository: HomeRepositoryProtocol) { self.repository = repository }
    func execute() async -> [Banner] { await repository.fetchBanners() }
}

struct FetchCategoriesUseCase {
    private let repository: HomeRepositoryProtocol
    init(repository: HomeRepositoryProtocol) { self.repository = repository }
    func execute() async -> [StoreCategory] { await repository.fetchCategories() }
}

struct FetchFeaturedStoresUseCase {
    private let repository: HomeRepositoryProtocol
    init(repository: HomeRepositoryProtocol) { self.repository = repository }
    func execute() async -> [Store] { await repository.fetchFeaturedStores() }
}

struct FetchStoresByCategoryUseCase {
    private let repository: HomeRepositoryProtocol
    init(repository: HomeRepositoryProtocol) { self.repository = repository }
    func execute(categoryType: String) async -> [Store] {
        await repository.fetchStores(by: categoryType)
    }
}
