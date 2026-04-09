import Foundation

// MARK: — DTO
struct AddressDTO: Decodable {
    let id: String
    let label: String
    let street: String
    let city: String
    let isDefault: Bool
}

// MARK: — Domain
struct Address: Identifiable, Sendable {
    let id: String
    let label: String
    let street: String
    let city: String
    let isDefault: Bool
}

// MARK: — UI Model
struct AddressUI: Identifiable {
    let id: String
    let label: String
    let fullAddress: String
    let isDefault: Bool
    let icon: String
}

// MARK: — Repository + UseCase
protocol ProfileRepositoryProtocol {
    func fetchAddresses() async -> [Address]
}

final class ProfileRepositoryImpl: ProfileRepositoryProtocol {
    func fetchAddresses() async -> [Address] {
        try? await Task.sleep(for: .milliseconds(300))
        return MockDataProvider.addresses.map {
            Address(id: $0.id, label: $0.label, street: $0.street, city: $0.city, isDefault: $0.isDefault)
        }
    }
}

struct FetchProfileUseCase {
    private let repository: ProfileRepositoryProtocol
    init(repository: ProfileRepositoryProtocol) { self.repository = repository }
    func fetchAddresses() async -> [Address] { await repository.fetchAddresses() }
}

// MARK: — Mapper
struct ProfileMapper {
    static func mapAddress(_ domain: Address) -> AddressUI {
        let icon = domain.label.lowercased().contains("trabajo") ? "briefcase.fill" : "house.fill"
        return AddressUI(
            id: domain.id,
            label: domain.label,
            fullAddress: "\(domain.street), \(domain.city)",
            isDefault: domain.isDefault,
            icon: icon
        )
    }
}

// MARK: — ViewModel
@Observable
@MainActor
final class ProfileViewModel {
    var addresses: [AddressUI] = []
    var isLoading = false

    private let useCase = FetchProfileUseCase(repository: ProfileRepositoryImpl())

    func loadData() async {
        isLoading = true
        let result = await useCase.fetchAddresses()
        addresses = result.map { ProfileMapper.mapAddress($0) }
        isLoading = false
    }
}
