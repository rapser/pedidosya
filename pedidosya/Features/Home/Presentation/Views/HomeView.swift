import SwiftUI

struct HomeView: View {
    @Environment(AppCoordinator.self) private var coordinator
    @State private var viewModel = HomeViewModel.make()
    @State private var path = NavigationPath()

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 24) {
                greetingSection
                if viewModel.isLoading {
                    loadingSkeletons
                } else {
                    if !viewModel.banners.isEmpty {
                        BannerCarouselView(banners: viewModel.banners)
                    }
                    categoriesSection
                    featuredStoresSection
                }
            }
            .padding(.bottom, 24)
        }
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(String(localized: "home.title"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text("PedidosYa")
                    .font(.system(size: 22, weight: .black, design: .rounded))
                    .foregroundStyle(AppColors.primaryOrange)
            }
            ToolbarItem(placement: .topBarTrailing) {
                Image(systemName: "bell.fill")
                    .foregroundStyle(AppColors.textPrimary)
            }
        }
        .navigationDestination(for: HomeRoute.self) { route in
            switch route {
            case .categoryStores(let id, let name):
                CategoryStoresView(categoryType: id, categoryName: name)
            case .storeDetail(let id, let name):
                StoreDetailView(storeId: id, storeName: name)
            }
        }
        .task {
            await viewModel.loadData()
        }
        .task {
            await viewModel.startListening()
        }
    }

    // MARK: — Greeting
    private var greetingSection: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(greetingText)
                .font(AppFonts.title3())
                .foregroundStyle(AppColors.textPrimary)
            Text(String(localized: "home.subtitle"))
                .font(AppFonts.bodySmall())
                .foregroundStyle(AppColors.textSecondary)
        }
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }

    private var greetingText: String {
        let name = coordinator.currentUser?.name.components(separatedBy: " ").first ?? ""
        return String(localized: "home.greeting") + (name.isEmpty ? "" : ", \(name)")
    }

    // MARK: — Categories
    private var categoriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(String(localized: "home.categories.title"))
                .sectionHeaderStyle()
                .padding(.horizontal, 16)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(viewModel.categories) { category in
                        NavigationLink(value: HomeRoute.categoryStores(
                            categoryId: category.type,
                            categoryName: category.name
                        )) {
                            CategoryTileView(category: category)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }

    // MARK: — Featured stores
    private var featuredStoresSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(String(localized: "home.featuredStores.title"))
                .sectionHeaderStyle()
                .padding(.horizontal, 16)

            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: 14
            ) {
                ForEach(viewModel.featuredStores) { store in
                    NavigationLink(value: HomeRoute.storeDetail(
                        storeId: store.id,
                        storeName: store.name
                    )) {
                        StoreCardView(store: store) {
                            Task { await toggleFavorite(store: store) }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
        }
    }

    // MARK: — Loading Skeleton
    private var loadingSkeletons: some View {
        VStack(spacing: 20) {
            ShimmerPlaceholderView(cornerRadius: 14)
                .frame(height: 160)
                .padding(.horizontal, 16)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                ForEach(0..<6, id: \.self) { _ in
                    ShimmerPlaceholderView(cornerRadius: 14)
                        .frame(height: 180)
                }
            }
            .padding(.horizontal, 16)
        }
    }

    private func toggleFavorite(store: StoreUI) async {
        let useCase = ToggleFavoriteUseCase(repository: FavoritesRepositoryImpl())
        _ = await useCase.execute(store: FavoriteStore(id: store.id, name: store.name, imageURL: store.imageURL, categoryType: store.categoryType))
        EventBus.shared.post(.favoritesUpdated)
    }
}
