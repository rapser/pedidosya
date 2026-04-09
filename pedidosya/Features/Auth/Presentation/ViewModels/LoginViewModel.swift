import Foundation

@Observable
@MainActor
final class LoginViewModel {
    var email       = ""
    var password    = ""
    var isLoading   = false
    var errorMessage: String?
    var loggedInUser: User?

    private let loginUseCase: LoginUseCase

    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }

    func handleLogin() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            let user = try await loginUseCase.execute(email: email, password: password)
            loggedInUser = user
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func handleSocialLogin() {
        errorMessage = String(localized: "auth.social.comingSoon")
    }
}

// MARK: — Dependency factory
extension LoginViewModel {
    static func make() -> LoginViewModel {
        let dataSource  = AuthMockDataSource()
        let repository  = AuthRepositoryImpl(dataSource: dataSource)
        let useCase     = LoginUseCase(repository: repository)
        return LoginViewModel(loginUseCase: useCase)
    }
}
