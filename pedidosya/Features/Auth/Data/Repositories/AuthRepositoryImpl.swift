import Foundation

final class AuthRepositoryImpl: AuthRepositoryProtocol {
    private let dataSource: AuthDataSourceProtocol

    init(dataSource: AuthDataSourceProtocol) {
        self.dataSource = dataSource
    }

    func login(email: String, password: String) async throws -> User {
        let dto = try await dataSource.login(email: email, password: password)
        return UserMapper.mapToDomain(dto: dto)
    }
}
