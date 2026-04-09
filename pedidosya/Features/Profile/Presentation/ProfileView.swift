import SwiftUI

struct ProfileView: View {
    @Environment(AppCoordinator.self) private var coordinator
    @State private var viewModel = ProfileViewModel()
    @State private var showOrders = false
    @State private var showLogoutAlert = false

    var body: some View {
        List {
            // User header
            userHeaderSection

            // My orders
            Section {
                NavigationLink {
                    NavigationStack {
                        OrdersView()
                    }
                } label: {
                    profileRow(icon: "list.bullet.clipboard.fill", title: String(localized: "profile.myOrders"), color: AppColors.primaryOrange)
                }
            }

            // Saved addresses
            Section(header: Text(String(localized: "profile.savedAddresses"))) {
                if viewModel.addresses.isEmpty {
                    Text(String(localized: "profile.noAddresses"))
                        .font(AppFonts.bodySmall())
                        .foregroundStyle(AppColors.textSecondary)
                } else {
                    ForEach(viewModel.addresses) { address in
                        HStack(spacing: 12) {
                            Image(systemName: address.icon)
                                .foregroundStyle(AppColors.primaryOrange)
                                .frame(width: 32)
                            VStack(alignment: .leading, spacing: 2) {
                                HStack {
                                    Text(address.label)
                                        .font(AppFonts.bodyMedium().bold())
                                        .foregroundStyle(AppColors.textPrimary)
                                    if address.isDefault {
                                        Text(String(localized: "profile.defaultAddress"))
                                            .font(AppFonts.caption2().bold())
                                            .foregroundStyle(AppColors.primaryOrange)
                                            .padding(.horizontal, 6).padding(.vertical, 2)
                                            .background(AppColors.primaryOrangeLight)
                                            .clipShape(Capsule())
                                    }
                                }
                                Text(address.fullAddress)
                                    .font(AppFonts.caption())
                                    .foregroundStyle(AppColors.textSecondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }

            // Settings
            Section {
                profileRow(icon: "bell.fill",        title: String(localized: "profile.notifications"), color: AppColors.warningYellow)
                profileRow(icon: "globe",             title: String(localized: "profile.language"),      color: AppColors.successGreen)
                profileRow(icon: "questionmark.circle.fill", title: String(localized: "profile.help"),   color: AppColors.iconGray)
            }

            // Logout
            Section {
                Button(role: .destructive) {
                    showLogoutAlert = true
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                        Text(String(localized: "profile.logout"))
                    }
                    .foregroundStyle(AppColors.errorRed)
                }
            }
        }
        .listStyle(.insetGrouped)
        .background(AppColors.backgroundGray.ignoresSafeArea())
        .navigationTitle(String(localized: "tab.profile"))
        .alert(String(localized: "profile.logoutConfirm.title"), isPresented: $showLogoutAlert) {
            Button(String(localized: "profile.logout"), role: .destructive) {
                coordinator.logout()
            }
            Button(String(localized: "common.cancel"), role: .cancel) {}
        } message: {
            Text(String(localized: "profile.logoutConfirm.message"))
        }
        .task { await viewModel.loadData() }
    }

    // MARK: — User header
    private var userHeaderSection: some View {
        Section {
            HStack(spacing: 14) {
                AsyncImage(url: URL(string: coordinator.currentUser?.avatarURL ?? "")) { phase in
                    switch phase {
                    case .success(let img):
                        img.resizable().scaledToFill()
                    default:
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .foregroundStyle(AppColors.primaryOrange)
                    }
                }
                .frame(width: 64, height: 64)
                .clipShape(Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(coordinator.currentUser?.name ?? "")
                        .font(AppFonts.title3())
                        .foregroundStyle(AppColors.textPrimary)
                    Text(coordinator.currentUser?.email ?? "")
                        .font(AppFonts.bodySmall())
                        .foregroundStyle(AppColors.textSecondary)
                }
            }
            .padding(.vertical, 8)
        }
    }

    private func profileRow(icon: String, title: String, color: Color) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .frame(width: 28)
            Text(title)
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textPrimary)
        }
        .padding(.vertical, 4)
    }
}
