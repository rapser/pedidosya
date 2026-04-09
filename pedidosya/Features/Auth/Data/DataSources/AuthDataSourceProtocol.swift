import Foundation

protocol AuthDataSourceProtocol {
    func login(email: String, password: String) async throws -> UserDTO
}
