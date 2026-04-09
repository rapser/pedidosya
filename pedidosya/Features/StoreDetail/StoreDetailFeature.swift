import Foundation

// MARK: — DTOs
struct ProductCategoryDTO: Decodable {
    let id: String
    let storeId: String
    let name: String
}

struct ProductDTO: Decodable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let imageURL: String
    let categoryId: String
    let storeId: String
    let isAvailable: Bool
}

// MARK: — Domain Entities
struct ProductCategory: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    var products: [Product] = []
}

struct Product: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let imageURL: String
    let categoryId: String
    let isAvailable: Bool
}

// MARK: — UI Models
struct ProductUI: Identifiable, Hashable {
    let id: String
    let name: String
    let description: String
    let price: String
    let rawPrice: Double
    let imageURL: String
    let categoryId: String
    let isAvailable: Bool
}

struct ProductCategoryUI: Identifiable, Hashable {
    let id: String
    let name: String
    var products: [ProductUI] = []
}

// MARK: — Repository Protocol
protocol StoreDetailRepositoryProtocol {
    func fetchProductCategories(storeId: String) async -> [ProductCategory]
}

// MARK: — Data Source Protocol
protocol StoreDetailDataSourceProtocol {
    func fetchProductCategories(storeId: String) async -> [ProductCategoryDTO]
    func fetchProducts(storeId: String) async -> [ProductDTO]
}

// MARK: — Mock Data Source
final class StoreDetailMockDataSource: StoreDetailDataSourceProtocol {
    func fetchProductCategories(storeId: String) async -> [ProductCategoryDTO] {
        try? await Task.sleep(for: .milliseconds(400))
        return MockDataProvider.productCategories.filter { $0.storeId == storeId }
    }
    func fetchProducts(storeId: String) async -> [ProductDTO] {
        try? await Task.sleep(for: .milliseconds(300))
        return MockDataProvider.products.filter { $0.storeId == storeId }
    }
}

// MARK: — Repository Implementation
final class StoreDetailRepositoryImpl: StoreDetailRepositoryProtocol {
    private let dataSource: StoreDetailDataSourceProtocol
    init(dataSource: StoreDetailDataSourceProtocol) { self.dataSource = dataSource }

    func fetchProductCategories(storeId: String) async -> [ProductCategory] {
        async let categoriesTask = dataSource.fetchProductCategories(storeId: storeId)
        async let productsTask   = dataSource.fetchProducts(storeId: storeId)
        let (cats, prods) = await (categoriesTask, productsTask)

        return cats.map { cat in
            var pc = ProductCategory(id: cat.id, name: cat.name)
            pc.products = prods
                .filter { $0.categoryId == cat.id }
                .map { Product(id: $0.id, name: $0.name, description: $0.description,
                               price: $0.price, imageURL: $0.imageURL,
                               categoryId: $0.categoryId, isAvailable: $0.isAvailable) }
            return pc
        }
    }
}

// MARK: — Use Case
struct FetchProductsByCategoryUseCase {
    private let repository: StoreDetailRepositoryProtocol
    init(repository: StoreDetailRepositoryProtocol) { self.repository = repository }
    func execute(storeId: String) async -> [ProductCategory] {
        await repository.fetchProductCategories(storeId: storeId)
    }
}

// MARK: — Mapper
struct StoreDetailMapper {
    static func mapProductCategory(_ domain: ProductCategory) -> ProductCategoryUI {
        var ui = ProductCategoryUI(id: domain.id, name: domain.name)
        ui.products = domain.products.map { mapProduct($0) }
        return ui
    }

    static func mapProduct(_ domain: Product) -> ProductUI {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "ARS"
        formatter.maximumFractionDigits = 0
        let priceStr = formatter.string(from: NSNumber(value: domain.price)) ?? "$\(Int(domain.price))"
        return ProductUI(
            id: domain.id,
            name: domain.name,
            description: domain.description,
            price: priceStr,
            rawPrice: domain.price,
            imageURL: domain.imageURL,
            categoryId: domain.categoryId,
            isAvailable: domain.isAvailable
        )
    }
}
