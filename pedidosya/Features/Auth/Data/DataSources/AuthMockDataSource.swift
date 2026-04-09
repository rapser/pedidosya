import Foundation

final class AuthMockDataSource: AuthDataSourceProtocol {
    // Dummy credentials
    private let validEmail    = "user@pedidosya.com"
    private let validPassword = "1234"

    func login(email: String, password: String) async throws -> UserDTO {
        // Simulate network delay
        try await Task.sleep(for: .seconds(1.5))

        guard email.lowercased() == validEmail, password == validPassword else {
            throw AuthError.invalidCredentials
        }

        return UserDTO(
            id: "usr_001",
            fullName: "Miguel Tomairo",
            email: email,
            avatarURL: "https://picsum.photos/seed/user001/200/200"
        )
    }
}
