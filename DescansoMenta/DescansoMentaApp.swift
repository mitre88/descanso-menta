//
//  DescansoMentaApp.swift
//  DescansoMenta
//
//  Created with Apple Intelligence
//  Mindfulness app with Liquid Glass Design
//

import SwiftUI

@main
struct DescansoMentaApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            if appState.hasCompletedOnboarding {
                ContentView()
                    .environmentObject(appState)
            } else {
                OnboardingView()
                    .environmentObject(appState)
            }
        }
    }
}

// App State Manager
class AppState: ObservableObject {
    @Published var hasCompletedOnboarding: Bool {
        didSet {
            UserDefaults.standard.set(hasCompletedOnboarding, forKey: "hasCompletedOnboarding")
        }
    }

    @Published var selectedTab: Int = 0
    @Published var userName: String = ""
    @Published var preferredMeditationDuration: Int = 10

    init() {
        self.hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
        self.userName = UserDefaults.standard.string(forKey: "userName") ?? ""
        self.preferredMeditationDuration = UserDefaults.standard.integer(forKey: "preferredDuration") != 0
            ? UserDefaults.standard.integer(forKey: "preferredDuration")
            : 10
    }

    func completeOnboarding(name: String) {
        self.userName = name
        self.hasCompletedOnboarding = true
        UserDefaults.standard.set(name, forKey: "userName")
    }
}
