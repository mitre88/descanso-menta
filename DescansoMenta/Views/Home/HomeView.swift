//
//  HomeView.swift
//  DescansoMenta
//
//  Home screen with AI recommendations
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var aiService = AIRecommendationService()
    @State private var currentTime = Date()

    let timer = Timer.publish(every: 60, on: .main, in: .common).autoconnect()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 30) {
                // Header
                headerView
                    .padding(.top, 20)

                // AI Recommendation Card
                if let recommendation = aiService.currentRecommendation {
                    AIRecommendationCard(recommendation: recommendation)
                        .springAppear(delay: 0.2)
                }

                // Quick Actions
                quickActionsGrid
                    .springAppear(delay: 0.3)

                // Today's sessions
                todaySessionsSection
                    .springAppear(delay: 0.4)

                // Mindful quote
                mindfulQuoteCard
                    .springAppear(delay: 0.5)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
        .onAppear {
            aiService.generateRecommendation(
                userName: appState.userName,
                timeOfDay: getTimeOfDay()
            )
        }
        .onReceive(timer) { _ in
            currentTime = Date()
        }
    }

    private var headerView: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(getGreeting())
                .font(.system(size: 18, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.9))

            Text(appState.userName.isEmpty ? "Bienvenido" : appState.userName)
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var quickActionsGrid: some View {
        VStack(spacing: 15) {
            HStack(spacing: 15) {
                QuickActionCard(
                    icon: "brain.head.profile",
                    title: "Meditación",
                    subtitle: "10 min",
                    gradient: AppGradients.meditation
                )

                QuickActionCard(
                    icon: "wind",
                    title: "Respiración",
                    subtitle: "5 min",
                    gradient: AppGradients.breathing
                )
            }

            HStack(spacing: 15) {
                QuickActionCard(
                    icon: "moon.stars.fill",
                    title: "Sueño",
                    subtitle: "15 min",
                    gradient: AppGradients.primary
                )

                QuickActionCard(
                    icon: "figure.walk",
                    title: "Caminar",
                    subtitle: "20 min",
                    gradient: AppGradients.success
                )
            }
        }
    }

    private var todaySessionsSection: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Hoy")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            VStack(spacing: 12) {
                SessionRowCard(
                    icon: "checkmark.circle.fill",
                    title: "Meditación matutina",
                    time: "8:30 AM",
                    duration: "10 min",
                    completed: true
                )

                SessionRowCard(
                    icon: "circle",
                    title: "Respiración consciente",
                    time: "2:00 PM",
                    duration: "5 min",
                    completed: false
                )
            }
        }
    }

    private var mindfulQuoteCard: some View {
        VStack(spacing: 15) {
            Image(systemName: "quote.opening")
                .font(.system(size: 30))
                .foregroundColor(.white.opacity(0.6))

            Text("La paz viene de dentro. No la busques fuera.")
                .font(.system(size: 20, weight: .medium, design: .rounded))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)

            Text("— Buda")
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundColor(.white.opacity(0.7))
        }
        .padding(30)
        .liquidGlassCard()
    }

    private func getGreeting() -> String {
        let hour = Calendar.current.component(.hour, from: currentTime)
        switch hour {
        case 0..<12: return "Buenos días"
        case 12..<19: return "Buenas tardes"
        default: return "Buenas noches"
        }
    }

    private func getTimeOfDay() -> String {
        let hour = Calendar.current.component(.hour, from: currentTime)
        switch hour {
        case 0..<12: return "morning"
        case 12..<17: return "afternoon"
        case 17..<21: return "evening"
        default: return "night"
        }
    }
}

struct QuickActionCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let gradient: LinearGradient

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 32))
                .foregroundColor(.white)

            Spacer()

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)

                Text(subtitle)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.8))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 140)
        .padding(20)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 25)
                    .fill(gradient)
                    .opacity(0.4)

                RoundedRectangle(cornerRadius: 25)
                    .fill(.ultraThinMaterial)

                RoundedRectangle(cornerRadius: 25)
                    .strokeBorder(Color.white.opacity(0.3), lineWidth: 1)
            }
        )
        .shadow(color: Color.black.opacity(0.15), radius: 15, x: 0, y: 8)
    }
}

struct SessionRowCard: View {
    let icon: String
    let title: String
    let time: String
    let duration: String
    let completed: Bool

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(completed ? .successGreen : .white.opacity(0.6))
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)

                Text("\(time) • \(duration)")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.7))
            }

            Spacer()
        }
        .padding(16)
        .liquidGlass(cornerRadius: 20)
    }
}

struct AIRecommendationCard: View {
    let recommendation: AIRecommendation

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Image(systemName: "sparkles")
                    .font(.system(size: 20))
                    .foregroundColor(.accentGold)

                Text("Recomendado para ti")
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)

                Spacer()

                Text("IA")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(.accentGold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(Color.accentGold.opacity(0.2))
                    )
            }

            Text(recommendation.title)
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            Text(recommendation.description)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
                .lineLimit(3)

            Button(action: {}) {
                HStack {
                    Text("Comenzar")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))

                    Image(systemName: "arrow.right")
                }
            }
            .buttonStyle(LiquidGlassButtonStyle(isProminent: true))
        }
        .padding(24)
        .liquidGlassCard()
        .shimmer()
    }
}

#Preview {
    HomeView()
        .environmentObject(AppState())
}
