import SwiftUI

struct FavoritesView: View {
    @State private var viewModel = FavoritesViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView().frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if viewModel.favorites.isEmpty {
                emptyState
            } else {
                favoritesGrid
            }
        }
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(String(localized: "tab.favorites"))
        .navigationDestination(for: HomeRoute.self) { route in
            if case .storeDetail(let id, let name) = route {
                StoreDetailView(storeId: id, storeName: name)
            }
        }
        .task { await viewModel.loadFavorites() }
        .task { await viewModel.startListening() }
    }

    private var favoritesGrid: some View {
        ScrollView {
            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: 14
            ) {
                ForEach(viewModel.favorites) { store in
                    NavigationLink(value: HomeRoute.storeDetail(storeId: store.id, storeName: store.name)) {
                        StoreCardView(store: store) {
                            Task {
                                let useCase = ToggleFavoriteUseCase(repository: FavoritesRepositoryImpl())
                                _ = await useCase.execute(store: FavoriteStore(
                                    id: store.id, name: store.name,
                                    imageURL: store.imageURL, categoryType: store.categoryType
                                ))
                                EventBus.shared.post(.favoritesUpdated)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(16)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart.slash")
                .resizable().scaledToFit().frame(width: 64, height: 64)
                .foregroundStyle(AppColors.iconGray)
            Text(String(localized: "favorites.empty"))
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
            Text(String(localized: "favorites.emptyHint"))
                .font(AppFonts.caption())
                .foregroundStyle(AppColors.textDisabled)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
