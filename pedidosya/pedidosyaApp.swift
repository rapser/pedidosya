//
//  pedidosyaApp.swift
//  pedidosya
//
//  Created by miguel tomairo on 8/04/26.
//

import SwiftUI

@main
struct pedidosyaApp: App {
    @State private var coordinator = AppCoordinator()

    var body: some Scene {
        WindowGroup {
            Group {
                if coordinator.showSplash {
                    SplashView()
                } else if coordinator.isAuthenticated {
                    MainTabView()
                } else {
                    LoginView()
                }
            }
            .environment(coordinator)
            .transition(.opacity)
        }
    }
}
