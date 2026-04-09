import SwiftUI

struct StoreDetailView: View {
    let storeId: String
    let storeName: String
    @State private var viewModel: StoreDetailViewModel
    @State private var addedProductId: String?

    init(storeId: String, storeName: String) {
        self.storeId   = storeId
        self.storeName = storeName
        _viewModel = State(wrappedValue: StoreDetailViewModel.make(storeId: storeId))
    }

    var body: some View {
        Group {
            if viewModel.isLoading {
                loadingSkeleton
            } else {
                contentView
            }
        }
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(storeName)
        .navigationBarTitleDisplayMode(.large)
        .task { await viewModel.loadData() }
    }

    // MARK: — Content
    private var contentView: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0, pinnedViews: []) {
                // Store header
                if let store = viewModel.store {
                    storeHeader(store: store)
                }

                // Product sections
                ForEach(viewModel.productCategories) { category in
                    Section {
                        VStack(spacing: 1) {
                            ForEach(category.products) { product in
                                ProductRowView(product: product, justAdded: addedProductId == product.id) {
                                    Task {
                                        await viewModel.addToCart(product: product)
                                        addedProductId = product.id
                                        try? await Task.sleep(for: .seconds(1.5))
                                        addedProductId = nil
                                    }
                                }
                            }
                        }
                        .background(AppColors.surfaceCard)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.horizontal, 16)
                        .padding(.bottom, 8)
                    } header: {
                        Text(category.name)
                            .sectionHeaderStyle()
                            .padding(.horizontal, 16)
                            .padding(.top, 20)
                            .padding(.bottom, 8)
                    }
                }
            }
            .padding(.bottom, 32)
        }
    }

    // MARK: — Store Header
    private func storeHeader(store: StoreUI) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            RemoteImageView(url: store.imageURL, placeholderIcon: "storefront")
                .frame(maxWidth: .infinity)
                .frame(height: 180)
                .clipped()

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(store.name)
                            .font(AppFonts.title2())
                            .foregroundStyle(AppColors.textPrimary)

                        HStack(spacing: 12) {
                            Label(store.rating, systemImage: "star.fill")
                                .foregroundStyle(AppColors.warningYellow)
                            Label(store.deliveryTime, systemImage: "clock")
                                .foregroundStyle(AppColors.textSecondary)
                        }
                        .font(AppFonts.bodySmall())
                    }
                    Spacer()
                    FavoriteButton(isFavorite: store.isFavorite) {
                        Task { await toggleFavorite(store: store) }
                    }
                }

                HStack(spacing: 16) {
                    infoChip(icon: "bicycle", text: store.deliveryFee)
                    infoChip(icon: "bag", text: store.minOrder)
                }

                if !store.isOpen {
                    Text(String(localized: "store.closed"))
                        .font(AppFonts.caption().bold())
                        .foregroundStyle(AppColors.errorRed)
                        .padding(.horizontal, 10).padding(.vertical, 4)
                        .background(AppColors.errorRed.opacity(0.1))
                        .clipShape(Capsule())
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
        }
        .background(AppColors.surfaceCard)
    }

    private func infoChip(icon: String, text: String) -> some View {
        Label(text, systemImage: icon)
            .font(AppFonts.caption())
            .foregroundStyle(AppColors.textSecondary)
            .padding(.horizontal, 10).padding(.vertical, 5)
            .background(AppColors.backgroundGray)
            .clipShape(Capsule())
    }

    private var loadingSkeleton: some View {
        VStack(spacing: 16) {
            ShimmerPlaceholderView(cornerRadius: 0).frame(height: 180)
            ForEach(0..<4, id: \.self) { _ in
                ShimmerPlaceholderView(cornerRadius: 12).frame(height: 80).padding(.horizontal, 16)
            }
        }
    }

    private func toggleFavorite(store: StoreUI) async {
        let useCase = ToggleFavoriteUseCase(repository: FavoritesRepositoryImpl())
        _ = await useCase.execute(store: FavoriteStore(id: store.id, name: store.name, imageURL: store.imageURL, categoryType: store.categoryType))
        EventBus.shared.post(.favoritesUpdated)
        await viewModel.loadData()
    }
}
