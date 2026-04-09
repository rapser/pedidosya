import Foundation

enum AuthError: LocalizedError {
    case invalidCredentials
    case emptyFields
    case unknownError

    var errorDescription: String? {
        switch self {
        case .invalidCredentials: return String(localized: "auth.error.invalidCredentials")
        case .emptyFields:        return String(localized: "auth.error.emptyFields")
        case .unknownError:       return String(localized: "error.generic")
        }
    }
}

struct LoginUseCase {
    private let repository: AuthRepositoryProtocol

    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }

    func execute(email: String, password: String) async throws -> User {
        guard !email.isEmpty, !password.isEmpty else {
            throw AuthError.emptyFields
        }
        return try await repository.login(email: email, password: password)
    }
}
