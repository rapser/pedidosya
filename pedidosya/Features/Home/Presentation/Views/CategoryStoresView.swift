import SwiftUI

struct CategoryStoresView: View {
    let categoryType: String
    let categoryName: String
    @State private var viewModel: CategoryStoresViewModel

    init(categoryType: String, categoryName: String) {
        self.categoryType = categoryType
        self.categoryName = categoryName
        _viewModel = State(wrappedValue: CategoryStoresViewModel.make(categoryType: categoryType))
    }

    var body: some View {
        Group {
            if viewModel.isLoading {
                loadingGrid
            } else if viewModel.stores.isEmpty {
                emptyState
            } else {
                storesGrid
            }
        }
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(categoryName)
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(for: HomeRoute.self) { route in
            if case .storeDetail(let id, let name) = route {
                StoreDetailView(storeId: id, storeName: name)
            }
        }
        .task { await viewModel.loadStores() }
    }

    private var storesGrid: some View {
        ScrollView {
            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: 14
            ) {
                ForEach(viewModel.stores) { store in
                    NavigationLink(value: HomeRoute.storeDetail(storeId: store.id, storeName: store.name)) {
                        StoreCardView(store: store) {
                            Task { await toggleFavorite(store: store) }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(16)
        }
    }

    private var loadingGrid: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                ForEach(0..<6, id: \.self) { _ in
                    ShimmerPlaceholderView(cornerRadius: 14).frame(height: 180)
                }
            }
            .padding(16)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "storefront")
                .resizable().scaledToFit().frame(width: 60, height: 60)
                .foregroundStyle(AppColors.iconGray)
            Text(String(localized: "search.noResults"))
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func toggleFavorite(store: StoreUI) async {
        let useCase = ToggleFavoriteUseCase(repository: FavoritesRepositoryImpl())
        _ = await useCase.execute(store: FavoriteStore(id: store.id, name: store.name, imageURL: store.imageURL, categoryType: store.categoryType))
        EventBus.shared.post(.favoritesUpdated)
        await viewModel.loadStores()
    }
}
