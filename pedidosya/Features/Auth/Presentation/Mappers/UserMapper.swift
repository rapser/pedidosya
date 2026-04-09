import Foundation

struct UserMapper {
    // Data → Domain
    static func mapToDomain(dto: UserDTO) -> User {
        User(
            id: dto.id,
            name: dto.fullName,
            email: dto.email,
            avatarURL: dto.avatarURL
        )
    }

    // Domain → UI
    static func mapToUI(domain: User) -> UserUI {
        UserUI(
            displayName: domain.name,
            email: domain.email,
            avatarURL: domain.avatarURL,
            greeting: String(localized: "home.greeting") + ", \(domain.name.components(separatedBy: " ").first ?? domain.name)"
        )
    }
}
