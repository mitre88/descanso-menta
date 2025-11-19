//
//  ContentView.swift
//  DescansoMenta
//
//  Main navigation view with tab bar
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab = 0

    var body: some View {
        ZStack {
            // Animated gradient background
            AnimatedGradientBackground()
                .ignoresSafeArea()

            TabView(selection: $selectedTab) {
                HomeView()
                    .tabItem {
                        Label("Inicio", systemImage: "house.fill")
                    }
                    .tag(0)

                MeditationView()
                    .tabItem {
                        Label("Meditar", systemImage: "brain.head.profile")
                    }
                    .tag(1)

                BreathingView()
                    .tabItem {
                        Label("Respirar", systemImage: "wind")
                    }
                    .tag(2)

                StatsView()
                    .tabItem {
                        Label("Progreso", systemImage: "chart.line.uptrend.xyaxis")
                    }
                    .tag(3)
            }
            .accentColor(.white)
        }
    }
}

struct AnimatedGradientBackground: View {
    @State private var animateGradient = false

    var body: some View {
        LinearGradient(
            colors: [
                Color(hex: "667eea"),
                Color(hex: "764ba2"),
                Color(hex: "f093fb"),
                Color(hex: "4facfe")
            ],
            startPoint: animateGradient ? .topLeading : .bottomLeading,
            endPoint: animateGradient ? .bottomTrailing : .topTrailing
        )
        .hueRotation(.degrees(animateGradient ? 45 : 0))
        .onAppear {
            withAnimation(.easeInOut(duration: 8).repeatForever(autoreverses: true)) {
                animateGradient.toggle()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
