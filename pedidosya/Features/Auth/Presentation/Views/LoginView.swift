import SwiftUI

struct LoginView: View {
    @Environment(AppCoordinator.self) private var coordinator
    @State private var viewModel = LoginViewModel.make()
    @FocusState private var focusedField: Field?

    enum Field { case email, password }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // MARK: — Header (naranja)
                headerSection

                // MARK: — Form (blanco)
                VStack(spacing: 20) {
                    emailField
                    passwordField
                    errorLabel
                    loginButton
                    dividerSection
                    socialButtons
                    hintSection
                }
                .padding(.horizontal, 24)
                .padding(.top, 32)
                .padding(.bottom, 40)
                .frame(maxWidth: .infinity)
                .background(AppColors.backgroundWhite)
            }
        }
        // Fondo naranja que sube hasta el notch/status bar
        .background(AppColors.primaryOrange.ignoresSafeArea(edges: .top))
        .scrollDismissesKeyboard(.interactively)
        .onChange(of: viewModel.loggedInUser) { _, user in
            guard let user else { return }
            coordinator.login(user: user)
        }
    }

    // MARK: — Header
    private var headerSection: some View {
        VStack(spacing: 8) {
            ZStack {
                AppColors.primaryOrange

                VStack(spacing: 12) {
                    Image(systemName: "bag.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 56, height: 56)
                        .foregroundStyle(AppColors.textOnPrimary)

                    Text("PedidosYa")
                        .font(.system(size: 32, weight: .black, design: .rounded))
                        .foregroundStyle(AppColors.textOnPrimary)
                }
            }
            .frame(height: 220)

            Text(String(localized: "auth.login.subtitle"))
                .font(AppFonts.bodyMedium())
                .foregroundStyle(AppColors.textSecondary)
                .padding(.top, 8)
        }
    }

    // MARK: — Email field
    private var emailField: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(String(localized: "auth.login.emailLabel"))
                .font(AppFonts.bodySmall())
                .foregroundStyle(AppColors.textSecondary)

            HStack {
                Image(systemName: "envelope.fill")
                    .foregroundStyle(AppColors.iconGray)
                TextField(String(localized: "auth.login.emailPlaceholder"), text: $viewModel.email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($focusedField, equals: .email)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .password }
            }
            .padding(.horizontal, 14)
            .frame(height: 52)
            .background(AppColors.backgroundGray)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(focusedField == .email ? AppColors.primaryOrange : Color.clear, lineWidth: 1.5)
            )
        }
    }

    // MARK: — Password field
    private var passwordField: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(String(localized: "auth.login.passwordLabel"))
                .font(AppFonts.bodySmall())
                .foregroundStyle(AppColors.textSecondary)

            HStack {
                Image(systemName: "lock.fill")
                    .foregroundStyle(AppColors.iconGray)
                SecureField(String(localized: "auth.login.passwordPlaceholder"), text: $viewModel.password)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.done)
                    .onSubmit { focusedField = nil }
            }
            .padding(.horizontal, 14)
            .frame(height: 52)
            .background(AppColors.backgroundGray)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(focusedField == .password ? AppColors.primaryOrange : Color.clear, lineWidth: 1.5)
            )
        }
    }

    // MARK: — Error label
    @ViewBuilder
    private var errorLabel: some View {
        if let msg = viewModel.errorMessage {
            HStack(spacing: 6) {
                Image(systemName: "exclamationmark.circle.fill")
                Text(msg)
                    .font(AppFonts.caption())
            }
            .foregroundStyle(AppColors.errorRed)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: — Login button
    private var loginButton: some View {
        Button {
            focusedField = nil
            Task { await viewModel.handleLogin() }
        } label: {
            if viewModel.isLoading {
                ProgressView().tint(AppColors.textOnPrimary)
            } else {
                Text(String(localized: "auth.login.button"))
            }
        }
        .buttonStyle(PrimaryButtonStyle())
        .disabled(viewModel.isLoading)
        .padding(.top, 8)
    }

    // MARK: — Divider
    private var dividerSection: some View {
        HStack {
            Rectangle().frame(height: 1).foregroundStyle(AppColors.divider)
            Text(String(localized: "auth.login.orDivider"))
                .font(AppFonts.caption())
                .foregroundStyle(AppColors.textDisabled)
                .padding(.horizontal, 8)
            Rectangle().frame(height: 1).foregroundStyle(AppColors.divider)
        }
    }

    // MARK: — Social buttons
    private var socialButtons: some View {
        VStack(spacing: 12) {
            Button {
                viewModel.handleSocialLogin()
            } label: {
                HStack(spacing: 10) {
                    Image(systemName: "apple.logo")
                    Text(String(localized: "auth.login.appleButton"))
                }
            }
            .buttonStyle(SecondaryButtonStyle())

            Button {
                viewModel.handleSocialLogin()
            } label: {
                HStack(spacing: 10) {
                    Image(systemName: "globe")
                    Text(String(localized: "auth.login.googleButton"))
                }
            }
            .buttonStyle(SecondaryButtonStyle())
        }
    }

    // MARK: — Hint
    private var hintSection: some View {
        VStack(spacing: 4) {
            Text(String(localized: "auth.login.demoHint"))
                .font(AppFonts.caption())
                .foregroundStyle(AppColors.textDisabled)
                .multilineTextAlignment(.center)
            Text("user@pedidosya.com / 1234")
                .font(AppFonts.caption().bold())
                .foregroundStyle(AppColors.primaryOrange)
        }
        .padding(.top, 8)
    }
}
