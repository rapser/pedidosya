import Foundation

struct UserDTO: Decodable {
    let id: String
    let fullName: String
    let email: String
    let avatarURL: String
}
