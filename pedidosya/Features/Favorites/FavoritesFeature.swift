import Foundation

struct FavoriteStore: Identifiable, Sendable, Hashable {
    let id: String
    let name: String
    let imageURL: String
    let categoryType: String
}

actor FavoritesLocalDataSource {
    static let shared = FavoritesLocalDataSource()
    private init() {}

    private var favorites: Set<String> = []   // store IDs
    private var favoriteStores: [String: FavoriteStore] = [:]

    func toggle(store: FavoriteStore) -> Bool {
        if favorites.contains(store.id) {
            favorites.remove(store.id)
            favoriteStores.removeValue(forKey: store.id)
            return false
        } else {
            favorites.insert(store.id)
            favoriteStores[store.id] = store
            return true
        }
    }

    func isFavorite(id: String) -> Bool { favorites.contains(id) }
    func getAllIds() -> Set<String> { favorites }
    func getAll() -> [FavoriteStore] { Array(favoriteStores.values) }
}

// MARK: — Repository
protocol FavoritesRepositoryProtocol {
    func toggle(store: FavoriteStore) async -> Bool
    func isFavorite(id: String) async -> Bool
    func fetchAll() async -> [FavoriteStore]
}

final class FavoritesRepositoryImpl: FavoritesRepositoryProtocol {
    private let dataSource = FavoritesLocalDataSource.shared

    func toggle(store: FavoriteStore) async -> Bool {
        await dataSource.toggle(store: store)
    }
    func isFavorite(id: String) async -> Bool {
        await dataSource.isFavorite(id: id)
    }
    func fetchAll() async -> [FavoriteStore] {
        await dataSource.getAll()
    }
}

// MARK: — Use Cases
struct ToggleFavoriteUseCase {
    private let repository: FavoritesRepositoryProtocol
    init(repository: FavoritesRepositoryProtocol) { self.repository = repository }
    func execute(store: FavoriteStore) async -> Bool {
        await repository.toggle(store: store)
    }
}

struct FetchFavoritesUseCase {
    private let repository: FavoritesRepositoryProtocol
    init(repository: FavoritesRepositoryProtocol) { self.repository = repository }
    func execute() async -> [FavoriteStore] { await repository.fetchAll() }
}

struct IsFavoriteUseCase {
    private let repository: FavoritesRepositoryProtocol
    init(repository: FavoritesRepositoryProtocol) { self.repository = repository }
    func execute(id: String) async -> Bool { await repository.isFavorite(id: id) }
}

// MARK: — ViewModel
@Observable
@MainActor
final class FavoritesViewModel {
    var favorites: [StoreUI] = []
    var isLoading = false
    private let eventStreamId = "FavoritesViewModel"

    private let fetchUseCase = FetchFavoritesUseCase(repository: FavoritesRepositoryImpl())

    func loadFavorites() async {
        isLoading = true
        let stores = await fetchUseCase.execute()
        favorites = stores.map { fav in
            StoreUI(
                id: fav.id, name: fav.name, imageURL: fav.imageURL,
                categoryType: fav.categoryType,
                rating: "—", deliveryTime: "—", deliveryFee: "—", minOrder: "—",
                isOpen: true, isFavorite: true
            )
        }
        isLoading = false
    }

    func startListening() async {
        let stream = EventBus.shared.makeStream(id: eventStreamId)
        for await event in stream {
            if case .favoritesUpdated = event { await loadFavorites() }
        }
    }
}
