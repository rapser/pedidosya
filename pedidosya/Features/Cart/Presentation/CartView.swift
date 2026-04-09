import SwiftUI

struct CartView: View {
    @State private var viewModel = CartViewModel()
    @State private var showCheckout = false

    var body: some View {
        Group {
            if viewModel.summary.isEmpty {
                emptyState
            } else {
                cartContent
            }
        }
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(String(localized: "cart.title"))
        .sheet(isPresented: $showCheckout) {
            CheckoutView(summary: viewModel.summary) {
                Task {
                    await viewModel.confirmOrder()
                    showCheckout = false
                }
            }
        }
        .task { await viewModel.loadCart() }
        .task { await viewModel.startListening() }
    }

    // MARK: — Cart content
    private var cartContent: some View {
        VStack(spacing: 0) {
            List {
                ForEach(viewModel.summary.items) { item in
                    cartRow(item: item)
                        .listRowBackground(AppColors.surfaceCard)
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let item = viewModel.summary.items[index]
                        Task { await viewModel.remove(productId: item.productId) }
                    }
                }
            }
            .listStyle(.plain)

            // Summary footer
            summaryFooter
        }
    }

    private func cartRow(item: CartItemUI) -> some View {
        HStack(spacing: 12) {
            RemoteImageView(url: item.imageURL, placeholderIcon: "fork.knife")
                .frame(width: 64, height: 64)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(AppFonts.bodyMedium().bold())
                    .foregroundStyle(AppColors.textPrimary)
                    .lineLimit(2)
                Text(item.subtotal)
                    .font(AppFonts.bodySmall())
                    .foregroundStyle(AppColors.primaryOrange)
            }

            Spacer()

            // Stepper
            HStack(spacing: 12) {
                Button {
                    Task { await viewModel.decrease(productId: item.productId) }
                } label: {
                    Image(systemName: item.quantity == 1 ? "trash" : "minus")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(item.quantity == 1 ? AppColors.errorRed : AppColors.primaryOrange)
                        .frame(width: 28, height: 28)
                        .background(item.quantity == 1 ? AppColors.errorRed.opacity(0.1) : AppColors.primaryOrangeLight)
                        .clipShape(Circle())
                }

                Text("\(item.quantity)")
                    .font(AppFonts.button())
                    .foregroundStyle(AppColors.textPrimary)
                    .frame(minWidth: 20)

                Button {
                    Task { await viewModel.increase(productId: item.productId) }
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(AppColors.primaryOrange)
                        .frame(width: 28, height: 28)
                        .background(AppColors.primaryOrangeLight)
                        .clipShape(Circle())
                }
            }
        }
        .padding(.vertical, 4)
    }

    private var summaryFooter: some View {
        VStack(spacing: 12) {
            Divider()
            VStack(spacing: 8) {
                summaryRow(label: String(localized: "cart.subtotal"), value: viewModel.summary.subtotalDisplay)
                summaryRow(label: String(localized: "cart.deliveryFee"), value: viewModel.summary.deliveryFeeDisplay)
                Divider()
                summaryRow(label: String(localized: "cart.total"), value: viewModel.summary.totalDisplay, bold: true)
            }
            .padding(.horizontal, 20)

            Button(String(localized: "cart.checkout")) {
                showCheckout = true
            }
            .buttonStyle(PrimaryButtonStyle())
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
        .background(AppColors.surfaceCard)
    }

    private func summaryRow(label: String, value: String, bold: Bool = false) -> some View {
        HStack {
            Text(label)
                .font(bold ? AppFonts.button() : AppFonts.bodyMedium())
                .foregroundStyle(bold ? AppColors.textPrimary : AppColors.textSecondary)
            Spacer()
            Text(value)
                .font(bold ? AppFonts.button() : AppFonts.bodyMedium())
                .foregroundStyle(bold ? AppColors.primaryOrange : AppColors.textPrimary)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "cart")
                .resizable().scaledToFit().frame(width: 70, height: 70)
                .foregroundStyle(AppColors.iconGray)
            Text(String(localized: "cart.empty"))
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
