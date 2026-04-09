import Foundation

// MARK: — Home routes
enum HomeRoute: Hashable {
    case categoryStores(categoryId: String, categoryName: String)
    case storeDetail(storeId: String, storeName: String)
}

// MARK: — Auth routes
enum AuthRoute: Hashable {
    case register
    case forgotPassword
}

// MARK: — Orders routes
enum OrdersRoute: Hashable {
    case trackOrder(orderId: String)
}

// MARK: — Profile routes
enum ProfileRoute: Hashable {
    case editProfile
    case savedAddresses
    case myOrders
}
