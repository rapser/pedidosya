import Foundation

@Observable
@MainActor
final class CategoryStoresViewModel {
    var stores:   [StoreUI] = []
    var isLoading = false

    private let categoryType: String
    private let fetchUseCase: FetchStoresByCategoryUseCase

    init(categoryType: String, fetchUseCase: FetchStoresByCategoryUseCase) {
        self.categoryType = categoryType
        self.fetchUseCase = fetchUseCase
    }

    func loadStores() async {
        isLoading = true
        let result = await fetchUseCase.execute(categoryType: categoryType)
        let favoriteIds = await FavoritesLocalDataSource.shared.getAllIds()
        stores = result.map { HomeMapper.mapStore($0, isFavorite: favoriteIds.contains($0.id)) }
        isLoading = false
    }
}

extension CategoryStoresViewModel {
    static func make(categoryType: String) -> CategoryStoresViewModel {
        let ds   = HomeMockDataSource()
        let repo = HomeRepositoryImpl(dataSource: ds)
        return CategoryStoresViewModel(
            categoryType: categoryType,
            fetchUseCase: FetchStoresByCategoryUseCase(repository: repo)
        )
    }
}
