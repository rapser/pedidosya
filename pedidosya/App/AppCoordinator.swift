import SwiftUI

@Observable
@MainActor
final class AppCoordinator {
    var isAuthenticated = false
    var showSplash      = true
    var currentUser: User?

    init() {
        Task {
            try? await Task.sleep(for: .seconds(2))
            withAnimation(.easeInOut(duration: 0.4)) {
                showSplash = false
            }
        }
    }

    func login(user: User) {
        withAnimation(.easeInOut(duration: 0.3)) {
            currentUser = user
            isAuthenticated = true
        }
        EventBus.shared.post(.userLoggedIn)
    }

    func logout() {
        withAnimation(.easeInOut(duration: 0.3)) {
            currentUser = nil
            isAuthenticated = false
        }
        EventBus.shared.post(.userLoggedOut)
    }
}
