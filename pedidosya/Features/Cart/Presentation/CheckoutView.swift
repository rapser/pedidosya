import SwiftUI

struct CheckoutView: View {
    let summary: CartSummaryUI
    let onConfirm: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var selectedAddressId = "addr_1"
    @State private var isLoading = false
    @State private var showSuccess = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Address selector
                    addressSection
                    // Order summary
                    orderSummarySection
                    // Payment
                    paymentSection
                }
                .padding(16)
                .padding(.bottom, 24)
            }
            .background(AppColors.backgroundGray.ignoresSafeArea())
            .navigationTitle(String(localized: "checkout.title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(String(localized: "common.cancel")) { dismiss() }
                        .foregroundStyle(AppColors.primaryOrange)
                }
            }
            .safeAreaInset(edge: .bottom) {
                confirmButton
            }
            .alert(String(localized: "checkout.success.title"), isPresented: $showSuccess) {
                Button("OK") { dismiss() }
            } message: {
                Text(String(localized: "checkout.success.message"))
            }
        }
    }

    // MARK: — Address
    private var addressSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(String(localized: "checkout.deliveryAddress"))
                .sectionHeaderStyle()

            VStack(spacing: 1) {
                ForEach(MockDataProvider.addresses, id: \.id) { address in
                    Button {
                        selectedAddressId = address.id
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: address.id == selectedAddressId ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(address.id == selectedAddressId ? AppColors.primaryOrange : AppColors.iconGray)

                            VStack(alignment: .leading, spacing: 2) {
                                Text(address.label)
                                    .font(AppFonts.bodyMedium().bold())
                                    .foregroundStyle(AppColors.textPrimary)
                                Text(address.street)
                                    .font(AppFonts.caption())
                                    .foregroundStyle(AppColors.textSecondary)
                            }
                            Spacer()
                        }
                        .padding(14)
                        .background(AppColors.surfaceCard)
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        }
    }

    // MARK: — Order summary
    private var orderSummarySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(String(localized: "checkout.orderSummary"))
                .sectionHeaderStyle()

            VStack(spacing: 0) {
                ForEach(summary.items) { item in
                    HStack {
                        Text("\(item.quantity)x \(item.name)")
                            .font(AppFonts.bodySmall())
                            .foregroundStyle(AppColors.textPrimary)
                        Spacer()
                        Text(item.subtotal)
                            .font(AppFonts.bodySmall())
                            .foregroundStyle(AppColors.textSecondary)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)

                    if item.id != summary.items.last?.id {
                        Divider().padding(.horizontal, 14)
                    }
                }
            }
            .background(AppColors.surfaceCard)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        }
    }

    // MARK: — Payment
    private var paymentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(String(localized: "checkout.paymentMethod"))
                .sectionHeaderStyle()

            HStack(spacing: 12) {
                Image(systemName: "creditcard.fill")
                    .foregroundStyle(AppColors.primaryOrange)
                Text(String(localized: "checkout.paymentCard"))
                    .font(AppFonts.bodyMedium())
                    .foregroundStyle(AppColors.textPrimary)
                Spacer()
                Text("**** 4242")
                    .font(AppFonts.bodySmall())
                    .foregroundStyle(AppColors.textSecondary)
            }
            .padding(14)
            .background(AppColors.surfaceCard)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.05), radius: 4, y: 2)

            // Total
            HStack {
                Text(String(localized: "cart.total"))
                    .font(AppFonts.button())
                Spacer()
                Text(summary.totalDisplay)
                    .font(AppFonts.title3())
                    .foregroundStyle(AppColors.primaryOrange)
            }
            .padding(.top, 4)
        }
    }

    // MARK: — Confirm button
    private var confirmButton: some View {
        Button {
            isLoading = true
            onConfirm()
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                isLoading = false
                showSuccess = true
            }
        } label: {
            if isLoading {
                ProgressView().tint(AppColors.textOnPrimary)
            } else {
                Text(String(localized: "checkout.confirm"))
            }
        }
        .buttonStyle(PrimaryButtonStyle())
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(AppColors.backgroundWhite)
        .disabled(isLoading)
    }
}
