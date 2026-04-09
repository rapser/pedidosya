import Foundation

// MARK: — DTOs
struct OrderItemDTO: Decodable {
    let name: String
    let quantity: Int
    let price: Double
}

struct OrderDTO: Decodable {
    let id: String
    let storeName: String
    let storeImageURL: String
    let items: [OrderItemDTO]
    let total: Double
    let status: String
    let date: Date
    let address: String
}

// MARK: — Domain Entities
enum OrderStatus: String, Sendable, CaseIterable {
    case pending    = "pending"
    case preparing  = "preparing"
    case onTheWay   = "on_the_way"
    case delivered  = "delivered"

    var localizedTitle: String {
        switch self {
        case .pending:   return String(localized: "orders.tracking.status.pending")
        case .preparing: return String(localized: "orders.tracking.status.preparing")
        case .onTheWay:  return String(localized: "orders.tracking.status.onTheWay")
        case .delivered: return String(localized: "orders.tracking.status.delivered")
        }
    }

    var icon: String {
        switch self {
        case .pending:   return "clock.fill"
        case .preparing: return "flame.fill"
        case .onTheWay:  return "bicycle"
        case .delivered: return "checkmark.circle.fill"
        }
    }

    var stepIndex: Int {
        switch self {
        case .pending:   return 0
        case .preparing: return 1
        case .onTheWay:  return 2
        case .delivered: return 3
        }
    }
}

struct OrderItem: Sendable {
    let name: String
    let quantity: Int
    let price: Double
}

struct Order: Identifiable, Sendable {
    let id: String
    let storeName: String
    let storeImageURL: String
    let items: [OrderItem]
    let total: Double
    let status: OrderStatus
    let date: Date
    let address: String
}

// MARK: — UI Models
struct OrderItemUI {
    let name: String
    let quantity: Int
    let subtotal: String
}

struct OrderUI: Identifiable {
    let id: String
    let storeName: String
    let storeImageURL: String
    let items: [OrderItemUI]
    let total: String
    let status: OrderStatus
    let statusLabel: String
    let dateLabel: String
    let address: String
    let isActive: Bool
}

// MARK: — Repository + DataSource
protocol OrdersRepositoryProtocol {
    func fetchOrders() async -> [Order]
}

final class OrdersMockDataSource {
    func fetchOrders() async -> [OrderDTO] {
        try? await Task.sleep(for: .milliseconds(500))
        return MockDataProvider.orders
    }
}

final class OrdersRepositoryImpl: OrdersRepositoryProtocol {
    private let dataSource = OrdersMockDataSource()

    func fetchOrders() async -> [Order] {
        await dataSource.fetchOrders().compactMap { dto in
            guard let status = OrderStatus(rawValue: dto.status) else { return nil }
            return Order(
                id: dto.id, storeName: dto.storeName, storeImageURL: dto.storeImageURL,
                items: dto.items.map { OrderItem(name: $0.name, quantity: $0.quantity, price: $0.price) },
                total: dto.total, status: status, date: dto.date, address: dto.address
            )
        }
    }
}

struct FetchOrdersUseCase {
    private let repository: OrdersRepositoryProtocol
    init(repository: OrdersRepositoryProtocol) { self.repository = repository }
    func execute() async -> [Order] { await repository.fetchOrders() }
}

// MARK: — Mapper
struct OrdersMapper {
    private static let currencyFormatter: NumberFormatter = {
        let f = NumberFormatter(); f.numberStyle = .currency
        f.currencyCode = "ARS"; f.maximumFractionDigits = 0; return f
    }()
    private static let dateFormatter: DateFormatter = {
        let f = DateFormatter(); f.dateStyle = .medium; f.timeStyle = .short; return f
    }()

    static func mapOrder(_ domain: Order) -> OrderUI {
        OrderUI(
            id: domain.id,
            storeName: domain.storeName,
            storeImageURL: domain.storeImageURL,
            items: domain.items.map { item in
                OrderItemUI(
                    name: item.name, quantity: item.quantity,
                    subtotal: currencyFormatter.string(from: NSNumber(value: item.price * Double(item.quantity))) ?? ""
                )
            },
            total: currencyFormatter.string(from: NSNumber(value: domain.total)) ?? "$\(Int(domain.total))",
            status: domain.status,
            statusLabel: domain.status.localizedTitle,
            dateLabel: dateFormatter.string(from: domain.date),
            address: domain.address,
            isActive: domain.status != .delivered
        )
    }
}

// MARK: — ViewModel
@Observable
@MainActor
final class OrdersViewModel {
    var orders: [OrderUI] = []
    var isLoading = false
    var selectedOrder: OrderUI?

    private let useCase = FetchOrdersUseCase(repository: OrdersRepositoryImpl())

    func loadOrders() async {
        isLoading = true
        let result = await useCase.execute()
        orders = result.map { OrdersMapper.mapOrder($0) }
        isLoading = false
    }
}
