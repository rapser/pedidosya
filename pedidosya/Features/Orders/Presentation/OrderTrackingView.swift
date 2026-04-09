import SwiftUI

struct OrderTrackingView: View {
    let order: OrderUI
    @State private var animatedStep = -1

    private let steps = OrderStatus.allCases

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Store info
                storeHeader

                // Tracking stepper
                trackingStepper

                // Delivery address
                addressSection

                // Order items
                itemsSection
            }
            .padding(16)
        }
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(String(localized: "orders.tracking.title"))
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            animateSteps()
        }
    }

    private var storeHeader: some View {
        HStack(spacing: 14) {
            RemoteImageView(url: order.storeImageURL, placeholderIcon: "storefront")
                .frame(width: 64, height: 64)

            VStack(alignment: .leading, spacing: 4) {
                Text(order.storeName)
                    .font(AppFonts.title3())
                    .foregroundStyle(AppColors.textPrimary)
                Text(String(localized: "orders.tracking.estimateLabel"))
                    .font(AppFonts.caption())
                    .foregroundStyle(AppColors.textSecondary)
                Text("30–40 min")
                    .font(AppFonts.bodyMedium().bold())
                    .foregroundStyle(AppColors.primaryOrange)
            }
        }
        .padding(16)
        .background(AppColors.surfaceCard)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var trackingStepper: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(String(localized: "orders.tracking.statusTitle"))
                .sectionHeaderStyle()
                .padding(.bottom, 16)

            ForEach(Array(steps.enumerated()), id: \.element) { index, step in
                HStack(alignment: .top, spacing: 16) {
                    // Icon + connector
                    VStack(spacing: 0) {
                        stepIcon(step: step, index: index)
                        if index < steps.count - 1 {
                            RoundedRectangle(cornerRadius: 2)
                                .fill(index < order.status.stepIndex ? AppColors.primaryOrange : AppColors.divider)
                                .frame(width: 2, height: 36)
                                .animation(.easeInOut(duration: 0.4).delay(Double(index) * 0.15), value: animatedStep)
                        }
                    }

                    // Label
                    VStack(alignment: .leading, spacing: 2) {
                        Text(step.localizedTitle)
                            .font(AppFonts.bodyMedium().bold())
                            .foregroundStyle(index <= order.status.stepIndex ? AppColors.textPrimary : AppColors.textDisabled)
                    }
                    .padding(.top, 4)
                }
            }
        }
        .padding(16)
        .background(AppColors.surfaceCard)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private func stepIcon(step: OrderStatus, index: Int) -> some View {
        let isCompleted = index <= order.status.stepIndex
        return ZStack {
            Circle()
                .fill(isCompleted ? AppColors.primaryOrange : AppColors.divider)
                .frame(width: 36, height: 36)
            Image(systemName: isCompleted ? step.icon : "circle")
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(isCompleted ? AppColors.textOnPrimary : AppColors.iconGray)
        }
        .scaleEffect(index == order.status.stepIndex ? 1.1 : 1.0)
        .animation(.spring(response: 0.4, dampingFraction: 0.6).delay(Double(index) * 0.15), value: animatedStep)
    }

    private var addressSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(String(localized: "checkout.deliveryAddress"), systemImage: "mappin.circle.fill")
                .sectionHeaderStyle()
            Text(order.address)
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColors.surfaceCard)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var itemsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(String(localized: "checkout.orderSummary"))
                .sectionHeaderStyle()

            VStack(spacing: 0) {
                ForEach(order.items, id: \.name) { item in
                    HStack {
                        Text("\(item.quantity)x \(item.name)")
                            .font(AppFonts.bodySmall())
                            .foregroundStyle(AppColors.textPrimary)
                        Spacer()
                        Text(item.subtotal)
                            .font(AppFonts.bodySmall())
                            .foregroundStyle(AppColors.textSecondary)
                    }
                    .padding(.horizontal, 14).padding(.vertical, 10)

                    if item.name != order.items.last?.name {
                        Divider().padding(.horizontal, 14)
                    }
                }
                Divider().padding(.horizontal, 14)
                HStack {
                    Text(String(localized: "cart.total"))
                        .font(AppFonts.button())
                    Spacer()
                    Text(order.total)
                        .font(AppFonts.button())
                        .foregroundStyle(AppColors.primaryOrange)
                }
                .padding(.horizontal, 14).padding(.vertical, 12)
            }
            .background(AppColors.surfaceCard)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }

    private func animateSteps() {
        for i in 0...order.status.stepIndex {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.2) {
                animatedStep = i
            }
        }
    }
}
