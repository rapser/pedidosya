import SwiftUI

struct OrdersView: View {
    @State private var viewModel = OrdersViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView().frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if viewModel.orders.isEmpty {
                emptyState
            } else {
                ordersList
            }
        }
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(String(localized: "orders.title"))
        .navigationDestination(for: OrdersRoute.self) { route in
            if case .trackOrder(let id) = route,
               let order = viewModel.orders.first(where: { $0.id == id }) {
                OrderTrackingView(order: order)
            }
        }
        .task { await viewModel.loadOrders() }
    }

    private var ordersList: some View {
        List(viewModel.orders) { order in
            NavigationLink(value: OrdersRoute.trackOrder(orderId: order.id)) {
                orderCard(order: order)
            }
            .listRowBackground(AppColors.surfaceCard)
            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
            .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
    }

    private func orderCard(order: OrderUI) -> some View {
        HStack(spacing: 12) {
            RemoteImageView(url: order.storeImageURL, placeholderIcon: "storefront")
                .frame(width: 60, height: 60)

            VStack(alignment: .leading, spacing: 4) {
                Text(order.storeName)
                    .font(AppFonts.bodyMedium().bold())
                    .foregroundStyle(AppColors.textPrimary)

                Text(order.items.map { "\($0.quantity)x \($0.name)" }.joined(separator: ", "))
                    .font(AppFonts.caption())
                    .foregroundStyle(AppColors.textSecondary)
                    .lineLimit(1)

                HStack(spacing: 8) {
                    Text(order.total)
                        .font(AppFonts.bodySmall().bold())
                        .foregroundStyle(AppColors.textPrimary)

                    statusBadge(order: order)
                }
            }

            Spacer()

            Text(order.dateLabel)
                .font(AppFonts.caption())
                .foregroundStyle(AppColors.textDisabled)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private func statusBadge(order: OrderUI) -> some View {
        let color: Color = order.status == .delivered ? AppColors.successGreen :
                           order.status == .onTheWay  ? AppColors.primaryOrange :
                           AppColors.warningYellow
        Text(order.statusLabel)
            .font(AppFonts.caption2().bold())
            .foregroundStyle(color)
            .padding(.horizontal, 8).padding(.vertical, 3)
            .background(color.opacity(0.15))
            .clipShape(Capsule())
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "list.bullet.clipboard")
                .resizable().scaledToFit().frame(width: 60, height: 60)
                .foregroundStyle(AppColors.iconGray)
            Text(String(localized: "orders.empty"))
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
