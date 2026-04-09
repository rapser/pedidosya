import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: Tab = .home
    @State private var cartItemCount = 0
    private let eventStreamId = "MainTabView"

    enum Tab: Int {
        case home, search, cart, favorites, profile
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                HomeView()
            }
            .tabItem { Label(String(localized: "tab.home"), systemImage: "house.fill") }
            .tag(Tab.home)

            NavigationStack {
                SearchView()
            }
            .tabItem { Label(String(localized: "tab.search"), systemImage: "magnifyingglass") }
            .tag(Tab.search)

            NavigationStack {
                CartView()
            }
            .tabItem {
                Label(String(localized: "tab.cart"), systemImage: "cart.fill")
            }
            .badge(cartItemCount > 0 ? "\(cartItemCount)" : nil)
            .tag(Tab.cart)

            NavigationStack {
                FavoritesView()
            }
            .tabItem { Label(String(localized: "tab.favorites"), systemImage: "heart.fill") }
            .tag(Tab.favorites)

            NavigationStack {
                ProfileView()
            }
            .tabItem { Label(String(localized: "tab.profile"), systemImage: "person.fill") }
            .tag(Tab.profile)
        }
        .tint(AppColors.primaryOrange)
        .task {
            await listenForCartUpdates()
        }
    }

    private func listenForCartUpdates() async {
        let stream = EventBus.shared.makeStream(id: eventStreamId)
        for await event in stream {
            if case .cartUpdated = event {
                cartItemCount = await CartLocalDataSource.shared.totalItemCount()
            }
        }
    }
}
