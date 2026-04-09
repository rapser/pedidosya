import Foundation

@Observable
@MainActor
final class HomeViewModel {
    var banners:        [BannerUI]   = []
    var categories:     [CategoryUI] = []
    var featuredStores: [StoreUI]    = []
    var isLoading = false
    private let eventStreamId = "HomeViewModel"

    private let fetchBannersUseCase:       FetchBannersUseCase
    private let fetchCategoriesUseCase:    FetchCategoriesUseCase
    private let fetchFeaturedStoresUseCase: FetchFeaturedStoresUseCase

    init(fetchBannersUseCase: FetchBannersUseCase,
         fetchCategoriesUseCase: FetchCategoriesUseCase,
         fetchFeaturedStoresUseCase: FetchFeaturedStoresUseCase) {
        self.fetchBannersUseCase        = fetchBannersUseCase
        self.fetchCategoriesUseCase     = fetchCategoriesUseCase
        self.fetchFeaturedStoresUseCase = fetchFeaturedStoresUseCase
    }

    func loadData() async {
        isLoading = true
        async let bannersTask    = fetchBannersUseCase.execute()
        async let categoriesTask = fetchCategoriesUseCase.execute()
        async let storesTask     = fetchFeaturedStoresUseCase.execute()

        let (b, c, s) = await (bannersTask, categoriesTask, storesTask)
        let favoriteIds = await FavoritesLocalDataSource.shared.getAllIds()

        banners        = b.map { HomeMapper.mapBanner($0) }
        categories     = c.map { HomeMapper.mapCategory($0) }
        featuredStores = s.map { HomeMapper.mapStore($0, isFavorite: favoriteIds.contains($0.id)) }
        isLoading = false
    }

    func startListening() async {
        let stream = EventBus.shared.makeStream(id: eventStreamId)
        for await event in stream {
            if case .favoritesUpdated = event {
                let favoriteIds = await FavoritesLocalDataSource.shared.getAllIds()
                featuredStores = featuredStores.map {
                    var s = $0; s.isFavorite = favoriteIds.contains($0.id); return s
                }
            }
        }
    }
}

extension HomeViewModel {
    static func make() -> HomeViewModel {
        let ds   = HomeMockDataSource()
        let repo = HomeRepositoryImpl(dataSource: ds)
        return HomeViewModel(
            fetchBannersUseCase:        FetchBannersUseCase(repository: repo),
            fetchCategoriesUseCase:     FetchCategoriesUseCase(repository: repo),
            fetchFeaturedStoresUseCase: FetchFeaturedStoresUseCase(repository: repo)
        )
    }
}
