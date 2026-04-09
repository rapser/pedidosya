import SwiftUI

struct SearchView: View {
    @State private var viewModel = SearchViewModel.make()
    @FocusState private var isSearchFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // Search bar
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(AppColors.iconGray)
                TextField(String(localized: "search.placeholder"), text: $viewModel.searchQuery)
                    .focused($isSearchFocused)
                    .submitLabel(.search)
                    .onSubmit { Task { await viewModel.performSearch() } }
                    .autocorrectionDisabled()

                if !viewModel.searchQuery.isEmpty {
                    Button {
                        viewModel.searchQuery = ""
                        viewModel.results = []
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(AppColors.iconGray)
                    }
                }
            }
            .padding(.horizontal, 14)
            .frame(height: 48)
            .background(AppColors.backgroundGray)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal, 16)
            .padding(.vertical, 12)

            Divider()

            // Results
            Group {
                if viewModel.isSearching {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.results.isEmpty && !viewModel.searchQuery.isEmpty {
                    emptyState
                } else if viewModel.searchQuery.isEmpty {
                    promptState
                } else {
                    resultsList
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(AppColors.backgroundWhite.ignoresSafeArea())
        .navigationTitle(String(localized: "tab.search"))
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: HomeRoute.self) { route in
            if case .storeDetail(let id, let name) = route {
                StoreDetailView(storeId: id, storeName: name)
            }
        }
        .onChange(of: viewModel.searchQuery) { _, _ in
            Task { await viewModel.performSearch() }
        }
    }

    private var resultsList: some View {
        List(viewModel.results) { store in
            NavigationLink(value: HomeRoute.storeDetail(storeId: store.id, storeName: store.name)) {
                HStack(spacing: 12) {
                    RemoteImageView(url: store.imageURL, placeholderIcon: "storefront")
                        .frame(width: 60, height: 60)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(store.name)
                            .font(AppFonts.bodyMedium().bold())
                            .foregroundStyle(AppColors.textPrimary)
                        HStack {
                            Label(store.rating, systemImage: "star.fill")
                                .font(AppFonts.caption())
                                .foregroundStyle(AppColors.warningYellow)
                            Text("·")
                            Label(store.deliveryTime, systemImage: "clock")
                                .font(AppFonts.caption())
                                .foregroundStyle(AppColors.textSecondary)
                        }
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .listStyle(.plain)
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 48))
                .foregroundStyle(AppColors.iconGray)
            Text(String(localized: "search.noResults"))
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
        }
    }

    private var promptState: some View {
        VStack(spacing: 12) {
            Image(systemName: "fork.knife.circle")
                .font(.system(size: 48))
                .foregroundStyle(AppColors.primaryOrangeLight)
            Text(String(localized: "search.prompt"))
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
        }
    }
}
