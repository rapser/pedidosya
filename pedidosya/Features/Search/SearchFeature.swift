import Foundation

protocol SearchRepositoryProtocol {
    func search(query: String) async -> [Store]
}

struct SearchStoresUseCase {
    private let repository: SearchRepositoryProtocol
    init(repository: SearchRepositoryProtocol) { self.repository = repository }
    func execute(query: String) async -> [Store] {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else { return [] }
        return await repository.search(query: query)
    }
}

final class SearchRepositoryImpl: SearchRepositoryProtocol {
    func search(query: String) async -> [Store] {
        try? await Task.sleep(for: .milliseconds(300))
        let q = query.lowercased()
        return MockDataProvider.stores
            .filter { $0.name.lowercased().contains(q) || $0.categoryType.lowercased().contains(q) }
            .map {
                Store(id: $0.id, name: $0.name, imageURL: $0.imageURL,
                      categoryType: $0.categoryType, rating: $0.rating,
                      deliveryTime: $0.deliveryTime, deliveryFee: $0.deliveryFee,
                      minOrder: $0.minOrder, isOpen: $0.isOpen)
            }
    }
}

@Observable
@MainActor
final class SearchViewModel {
    var searchQuery = ""
    var results: [StoreUI] = []
    var isSearching = false

    private let searchUseCase: SearchStoresUseCase

    init(searchUseCase: SearchStoresUseCase) {
        self.searchUseCase = searchUseCase
    }

    func performSearch() async {
        guard !searchQuery.isEmpty else { results = []; return }
        isSearching = true
        let stores = await searchUseCase.execute(query: searchQuery)
        let favoriteIds = await FavoritesLocalDataSource.shared.getAllIds()
        results = stores.map { HomeMapper.mapStore($0, isFavorite: favoriteIds.contains($0.id)) }
        isSearching = false
    }

    static func make() -> SearchViewModel {
        SearchViewModel(searchUseCase: SearchStoresUseCase(repository: SearchRepositoryImpl()))
    }
}
