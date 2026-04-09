import Foundation

@Observable
@MainActor
final class StoreDetailViewModel {
    var productCategories: [ProductCategoryUI] = []
    var isLoading = false
    var store: StoreUI?

    private let storeId: String
    private let fetchUseCase: FetchProductsByCategoryUseCase

    init(storeId: String, fetchUseCase: FetchProductsByCategoryUseCase) {
        self.storeId     = storeId
        self.fetchUseCase = fetchUseCase
    }

    func loadData() async {
        isLoading = true
        // Load store info from mock
        if let storeDTO = MockDataProvider.stores.first(where: { $0.id == storeId }) {
            let domain = Store(
                id: storeDTO.id, name: storeDTO.name, imageURL: storeDTO.imageURL,
                categoryType: storeDTO.categoryType, rating: storeDTO.rating,
                deliveryTime: storeDTO.deliveryTime, deliveryFee: storeDTO.deliveryFee,
                minOrder: storeDTO.minOrder, isOpen: storeDTO.isOpen
            )
            let favoriteIds = await FavoritesLocalDataSource.shared.getAllIds()
            store = HomeMapper.mapStore(domain, isFavorite: favoriteIds.contains(storeId))
        }
        let categories = await fetchUseCase.execute(storeId: storeId)
        productCategories = categories.map { StoreDetailMapper.mapProductCategory($0) }
        isLoading = false
    }

    func addToCart(product: ProductUI, quantity: Int = 1) async {
        let item = CartItem(
            productId: product.id,
            name: product.name,
            price: product.rawPrice,
            imageURL: product.imageURL,
            quantity: quantity
        )
        await CartLocalDataSource.shared.add(item)
        EventBus.shared.post(.cartUpdated)
    }
}

extension StoreDetailViewModel {
    static func make(storeId: String) -> StoreDetailViewModel {
        let ds   = StoreDetailMockDataSource()
        let repo = StoreDetailRepositoryImpl(dataSource: ds)
        return StoreDetailViewModel(
            storeId: storeId,
            fetchUseCase: FetchProductsByCategoryUseCase(repository: repo)
        )
    }
}
