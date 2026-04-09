import Foundation

// MARK: — Events
enum AppEvent: Sendable {
    case userLoggedIn
    case userLoggedOut
    case cartUpdated
    case addressChanged
    case favoritesUpdated
}

// MARK: — EventBus
@MainActor
final class EventBus {
    static let shared = EventBus()
    private init() {}

    private var registry: [String: AsyncStream<AppEvent>.Continuation] = [:]

    func post(_ event: AppEvent) {
        for continuation in registry.values {
            continuation.yield(event)
        }
    }

    func makeStream(id: String) -> AsyncStream<AppEvent> {
        let (stream, continuation) = AsyncStream<AppEvent>.makeStream()
        registry[id] = continuation
        return stream
    }

    func removeStream(id: String) {
        registry[id]?.finish()
        registry.removeValue(forKey: id)
    }
}
