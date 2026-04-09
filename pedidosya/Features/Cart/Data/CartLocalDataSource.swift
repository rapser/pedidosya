import Foundation

struct CartItem: Identifiable, Sendable, Hashable {
    let id = UUID()
    let productId: String
    let name: String
    let price: Double
    let imageURL: String
    var quantity: Int
}

actor CartLocalDataSource {
    static let shared = CartLocalDataSource()
    private init() {}

    private var items: [CartItem] = []

    func add(_ item: CartItem) {
        if let index = items.firstIndex(where: { $0.productId == item.productId }) {
            let existing = items[index]
            items[index] = CartItem(
                productId: existing.productId, name: existing.name,
                price: existing.price, imageURL: existing.imageURL,
                quantity: existing.quantity + item.quantity
            )
        } else {
            items.append(item)
        }
    }

    func increase(productId: String) {
        guard let index = items.firstIndex(where: { $0.productId == productId }) else { return }
        let item = items[index]
        items[index] = CartItem(productId: item.productId, name: item.name,
                                price: item.price, imageURL: item.imageURL,
                                quantity: item.quantity + 1)
    }

    func decrease(productId: String) {
        guard let index = items.firstIndex(where: { $0.productId == productId }) else { return }
        if items[index].quantity <= 1 {
            items.remove(at: index)
        } else {
            let item = items[index]
            items[index] = CartItem(productId: item.productId, name: item.name,
                                    price: item.price, imageURL: item.imageURL,
                                    quantity: item.quantity - 1)
        }
    }

    func remove(productId: String) {
        items.removeAll { $0.productId == productId }
    }

    func getItems() -> [CartItem] { items }

    func totalItemCount() -> Int { items.reduce(0) { $0 + $1.quantity } }

    func subtotal() -> Double { items.reduce(0) { $0 + $1.price * Double($1.quantity) } }

    func clear() { items.removeAll() }
}
