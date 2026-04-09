import Foundation

// MARK: — Central mock data source for all features

enum MockDataProvider {

    // MARK: — Categories
    static let categories: [CategoryDTO] = [
        CategoryDTO(id: "cat_1", name: "Restaurantes",   imageName: "cat_restaurants", type: "restaurant"),
        CategoryDTO(id: "cat_2", name: "Mercados",       imageName: "cat_markets",     type: "market"),
        CategoryDTO(id: "cat_3", name: "Farmacias",      imageName: "cat_pharmacy",    type: "pharmacy"),
        CategoryDTO(id: "cat_4", name: "Bebidas",        imageName: "cat_drinks",      type: "drinks"),
        CategoryDTO(id: "cat_5", name: "Postres",        imageName: "cat_desserts",    type: "desserts"),
        CategoryDTO(id: "cat_6", name: "Comida Rápida",  imageName: "cat_fast_food",   type: "fastFood")
    ]

    // MARK: — Banners
    static let banners: [BannerDTO] = [
        BannerDTO(id: "ban_1", imageURL: "https://picsum.photos/seed/promo1/800/300",
                  title: "50% OFF",          subtitle: "En tu primer pedido"),
        BannerDTO(id: "ban_2", imageURL: "https://picsum.photos/seed/promo2/800/300",
                  title: "Envío gratis",     subtitle: "En pedidos +$15.000"),
        BannerDTO(id: "ban_3", imageURL: "https://picsum.photos/seed/promo3/800/300",
                  title: "Nuevos locales",   subtitle: "Descúbrelos ahora"),
        BannerDTO(id: "ban_4", imageURL: "https://picsum.photos/seed/promo4/800/300",
                  title: "2x1 en postres",   subtitle: "Solo hoy")
    ]

    // MARK: — Stores
    static let stores: [StoreDTO] = [
        StoreDTO(id: "st_1",  name: "McDonald's",         imageURL: "https://picsum.photos/seed/mcdonalds/400/220",   categoryType: "fastFood",    rating: 4.5, deliveryTime: 25, deliveryFee: 1500, minOrder: 5000,  isOpen: true),
        StoreDTO(id: "st_2",  name: "Pizza Hut",          imageURL: "https://picsum.photos/seed/pizzahut/400/220",    categoryType: "restaurant",  rating: 4.2, deliveryTime: 35, deliveryFee: 1200, minOrder: 8000,  isOpen: true),
        StoreDTO(id: "st_3",  name: "Starbucks",          imageURL: "https://picsum.photos/seed/starbucks/400/220",   categoryType: "drinks",      rating: 4.7, deliveryTime: 20, deliveryFee: 900,  minOrder: 4000,  isOpen: true),
        StoreDTO(id: "st_4",  name: "Farmacia Cruz Verde",imageURL: "https://picsum.photos/seed/pharmacy1/400/220",   categoryType: "pharmacy",    rating: 4.8, deliveryTime: 30, deliveryFee: 0,    minOrder: 3000,  isOpen: true),
        StoreDTO(id: "st_5",  name: "Disco Supermercado", imageURL: "https://picsum.photos/seed/supermarket/400/220", categoryType: "market",      rating: 4.3, deliveryTime: 45, deliveryFee: 500,  minOrder: 10000, isOpen: true),
        StoreDTO(id: "st_6",  name: "Burger King",        imageURL: "https://picsum.photos/seed/burgerking/400/220",  categoryType: "fastFood",    rating: 4.1, deliveryTime: 28, deliveryFee: 1500, minOrder: 5000,  isOpen: true),
        StoreDTO(id: "st_7",  name: "Sushi Club",         imageURL: "https://picsum.photos/seed/sushiclub/400/220",   categoryType: "restaurant",  rating: 4.6, deliveryTime: 40, deliveryFee: 2000, minOrder: 12000, isOpen: false),
        StoreDTO(id: "st_8",  name: "La Pasta de Nonna",  imageURL: "https://picsum.photos/seed/pasta1/400/220",      categoryType: "restaurant",  rating: 4.4, deliveryTime: 35, deliveryFee: 1000, minOrder: 7000,  isOpen: true),
        StoreDTO(id: "st_9",  name: "Freddo Helados",     imageURL: "https://picsum.photos/seed/freddo/400/220",      categoryType: "desserts",    rating: 4.9, deliveryTime: 20, deliveryFee: 800,  minOrder: 3500,  isOpen: true),
        StoreDTO(id: "st_10", name: "Vea Mercado",        imageURL: "https://picsum.photos/seed/veamercado/400/220",  categoryType: "market",      rating: 4.0, deliveryTime: 50, deliveryFee: 600,  minOrder: 9000,  isOpen: true)
    ]

    // MARK: — Product categories within a store
    static let productCategories: [ProductCategoryDTO] = [
        ProductCategoryDTO(id: "pc_1", storeId: "st_1", name: "Hamburguesas"),
        ProductCategoryDTO(id: "pc_2", storeId: "st_1", name: "Papas y Acompañamientos"),
        ProductCategoryDTO(id: "pc_3", storeId: "st_1", name: "Bebidas"),
        ProductCategoryDTO(id: "pc_4", storeId: "st_1", name: "Postres"),
        ProductCategoryDTO(id: "pc_5", storeId: "st_2", name: "Pizzas"),
        ProductCategoryDTO(id: "pc_6", storeId: "st_2", name: "Pastas"),
        ProductCategoryDTO(id: "pc_7", storeId: "st_2", name: "Bebidas")
    ]

    // MARK: — Products
    static let products: [ProductDTO] = [
        // McDonald's
        ProductDTO(id: "p_1",  name: "Big Mac",                description: "La clásica con doble hamburguesa",   price: 9500,  imageURL: "https://picsum.photos/seed/bigmac/300/200",    categoryId: "pc_1", storeId: "st_1", isAvailable: true),
        ProductDTO(id: "p_2",  name: "McPollo",                description: "Tierna hamburguesa de pollo crujiente", price: 8500, imageURL: "https://picsum.photos/seed/mcpollo/300/200",   categoryId: "pc_1", storeId: "st_1", isAvailable: true),
        ProductDTO(id: "p_3",  name: "Cuarto de Libra",        description: "1/4 lb de carne con queso fundido",  price: 9000,  imageURL: "https://picsum.photos/seed/quarterpounder/300/200", categoryId: "pc_1", storeId: "st_1", isAvailable: true),
        ProductDTO(id: "p_4",  name: "Papas Grandes",          description: "Papas fritas crujientes tamaño grande", price: 3500, imageURL: "https://picsum.photos/seed/fries/300/200",      categoryId: "pc_2", storeId: "st_1", isAvailable: true),
        ProductDTO(id: "p_5",  name: "Coca-Cola 500ml",        description: "Bebida gasificada fría",              price: 2500,  imageURL: "https://picsum.photos/seed/cocacola/300/200",   categoryId: "pc_3", storeId: "st_1", isAvailable: true),
        ProductDTO(id: "p_6",  name: "McFlurry Oreo",          description: "Helado con galletas Oreo",            price: 4000,  imageURL: "https://picsum.photos/seed/mcflurry/300/200",   categoryId: "pc_4", storeId: "st_1", isAvailable: true),
        // Pizza Hut
        ProductDTO(id: "p_7",  name: "Pizza Pepperoni Lg",     description: "Pizza grande con pepperoni y mozzarella", price: 18000, imageURL: "https://picsum.photos/seed/pepperoni/300/200",  categoryId: "pc_5", storeId: "st_2", isAvailable: true),
        ProductDTO(id: "p_8",  name: "Pizza Hawaiana Md",      description: "Con jamón y piña",                    price: 14000, imageURL: "https://picsum.photos/seed/hawaii/300/200",     categoryId: "pc_5", storeId: "st_2", isAvailable: true),
        ProductDTO(id: "p_9",  name: "Spaghetti Bolognesa",    description: "Pasta con salsa de carne",            price: 10500, imageURL: "https://picsum.photos/seed/spaghetti/300/200",  categoryId: "pc_6", storeId: "st_2", isAvailable: true),
        ProductDTO(id: "p_10", name: "Sprite 500ml",           description: "Limón y lima",                        price: 2500,  imageURL: "https://picsum.photos/seed/sprite/300/200",     categoryId: "pc_7", storeId: "st_2", isAvailable: true)
    ]

    // MARK: — Orders
    static let orders: [OrderDTO] = [
        OrderDTO(
            id: "ord_1",
            storeName: "McDonald's",
            storeImageURL: "https://picsum.photos/seed/mcdonalds/400/220",
            items: [
                OrderItemDTO(name: "Big Mac", quantity: 2, price: 9500),
                OrderItemDTO(name: "Papas Grandes", quantity: 1, price: 3500)
            ],
            total: 22500,
            status: "delivered",
            date: Date().addingTimeInterval(-86400),
            address: "Av. Corrientes 1234, Buenos Aires"
        ),
        OrderDTO(
            id: "ord_2",
            storeName: "Pizza Hut",
            storeImageURL: "https://picsum.photos/seed/pizzahut/400/220",
            items: [
                OrderItemDTO(name: "Pizza Pepperoni Lg", quantity: 1, price: 18000),
                OrderItemDTO(name: "Sprite 500ml", quantity: 2, price: 2500)
            ],
            total: 23000,
            status: "on_the_way",
            date: Date().addingTimeInterval(-3600),
            address: "Av. Santa Fe 456, Buenos Aires"
        ),
        OrderDTO(
            id: "ord_3",
            storeName: "Starbucks",
            storeImageURL: "https://picsum.photos/seed/starbucks/400/220",
            items: [
                OrderItemDTO(name: "Latte Grande", quantity: 1, price: 6500)
            ],
            total: 6500,
            status: "preparing",
            date: Date().addingTimeInterval(-1800),
            address: "Av. Corrientes 1234, Buenos Aires"
        )
    ]

    // MARK: — Addresses
    static let addresses: [AddressDTO] = [
        AddressDTO(id: "addr_1", label: "Casa",    street: "Av. Corrientes 1234, Piso 3",  city: "Buenos Aires", isDefault: true),
        AddressDTO(id: "addr_2", label: "Trabajo", street: "Av. Santa Fe 789, Oficina 12", city: "Buenos Aires", isDefault: false)
    ]
}
