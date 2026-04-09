import Foundation

struct User: Identifiable, Sendable, Hashable {
    let id: String
    let name: String
    let email: String
    let avatarURL: String
}
