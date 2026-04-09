import Foundation

// MARK: — UI Models
struct CartItemUI: Identifiable, Hashable {
    let id: String
    let productId: String
    let name: String
    let imageURL: String
    let unitPrice: String
    let subtotal: String
    let rawUnitPrice: Double
    let quantity: Int
}

struct CartSummaryUI {
    let items: [CartItemUI]
    let subtotalDisplay: String
    let deliveryFeeDisplay: String
    let totalDisplay: String
    let rawSubtotal: Double
    let rawTotal: Double
    let isEmpty: Bool
}

// MARK: — Mapper
struct CartMapper {
    private static let formatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "ARS"
        f.maximumFractionDigits = 0
        return f
    }()

    static func mapItem(_ item: CartItem) -> CartItemUI {
        CartItemUI(
            id: item.id.uuidString,
            productId: item.productId,
            name: item.name,
            imageURL: item.imageURL,
            unitPrice: format(item.price),
            subtotal: format(item.price * Double(item.quantity)),
            rawUnitPrice: item.price,
            quantity: item.quantity
        )
    }

    static func mapSummary(items: [CartItem], deliveryFee: Double = 1500) -> CartSummaryUI {
        let subtotal = items.reduce(0) { $0 + $1.price * Double($1.quantity) }
        let total = subtotal + (items.isEmpty ? 0 : deliveryFee)
        return CartSummaryUI(
            items: items.map { mapItem($0) },
            subtotalDisplay: format(subtotal),
            deliveryFeeDisplay: items.isEmpty ? "-" : format(deliveryFee),
            totalDisplay: format(total),
            rawSubtotal: subtotal,
            rawTotal: total,
            isEmpty: items.isEmpty
        )
    }

    private static func format(_ value: Double) -> String {
        formatter.string(from: NSNumber(value: value)) ?? "$\(Int(value))"
    }
}

// MARK: — ViewModel
@Observable
@MainActor
final class CartViewModel {
    var summary: CartSummaryUI = CartMapper.mapSummary(items: [])
    var isLoading = false
    var checkoutConfirmed = false
    private let eventStreamId = "CartViewModel"

    func loadCart() async {
        isLoading = true
        let items = await CartLocalDataSource.shared.getItems()
        summary = CartMapper.mapSummary(items: items)
        isLoading = false
    }

    func increase(productId: String) async {
        await CartLocalDataSource.shared.increase(productId: productId)
        await loadCart()
        EventBus.shared.post(.cartUpdated)
    }

    func decrease(productId: String) async {
        await CartLocalDataSource.shared.decrease(productId: productId)
        await loadCart()
        EventBus.shared.post(.cartUpdated)
    }

    func remove(productId: String) async {
        await CartLocalDataSource.shared.remove(productId: productId)
        await loadCart()
        EventBus.shared.post(.cartUpdated)
    }

    func confirmOrder() async {
        isLoading = true
        try? await Task.sleep(for: .seconds(1.5))
        await CartLocalDataSource.shared.clear()
        await loadCart()
        EventBus.shared.post(.cartUpdated)
        checkoutConfirmed = true
        isLoading = false
    }

    func startListening() async {
        let stream = EventBus.shared.makeStream(id: eventStreamId)
        for await event in stream {
            if case .cartUpdated = event { await loadCart() }
        }
    }
}
