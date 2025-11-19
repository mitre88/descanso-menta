//
//  StatsView.swift
//  DescansoMenta
//
//  User progress and statistics
//

import SwiftUI

struct StatsView: View {
    @StateObject private var statsManager = StatsManager()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 8) {
                    Text("Tu Progreso")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    Text("Celebra tus logros")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                }
                .padding(.top, 20)
                .springAppear(delay: 0.1)

                // Streak card
                streakCard
                    .springAppear(delay: 0.2)

                // Stats overview
                statsOverviewGrid
                    .springAppear(delay: 0.3)

                // Session breakdown
                sessionBreakdownCard
                    .springAppear(delay: 0.4)

                // Weekly activity
                weeklyActivityCard
                    .springAppear(delay: 0.5)

                // Achievements
                achievementsSection
                    .springAppear(delay: 0.6)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
    }

    private var streakCard: some View {
        VStack(spacing: 20) {
            HStack {
                Image(systemName: "flame.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.accentCoral)

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("\(statsManager.stats.currentStreak)")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    Text(statsManager.stats.currentStreak == 1 ? "día" : "días")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                }
            }

            Divider()
                .background(Color.white.opacity(0.3))

            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Racha actual")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)

                    Text("¡Sigue así!")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.7))
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("Récord: \(statsManager.stats.longestStreak)")
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundColor(.accentGold)
                }
            }
        }
        .padding(24)
        .liquidGlassCard()
    }

    private var statsOverviewGrid: some View {
        VStack(spacing: 15) {
            HStack(spacing: 15) {
                StatCard(
                    icon: "checkmark.circle.fill",
                    value: "\(statsManager.stats.totalSessions)",
                    label: "Sesiones",
                    color: .successGreen
                )

                StatCard(
                    icon: "clock.fill",
                    value: "\(statsManager.stats.totalMinutes)",
                    label: "Minutos",
                    color: .mindfulBlue
                )
            }

            HStack(spacing: 15) {
                StatCard(
                    icon: "chart.line.uptrend.xyaxis",
                    value: "\(statsManager.stats.averageSessionDuration)",
                    label: "Promedio",
                    color: .mindfulPurple
                )

                StatCard(
                    icon: "star.fill",
                    value: "\(statsManager.achievementsUnlocked)",
                    label: "Logros",
                    color: .accentGold
                )
            }
        }
    }

    private var sessionBreakdownCard: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Tipos de Sesión")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            VStack(spacing: 12) {
                ForEach(Array(statsManager.stats.sessionsByType.sorted(by: { $0.value > $1.value })), id: \.key) { type, count in
                    SessionTypeRow(
                        type: type,
                        count: count,
                        total: statsManager.stats.totalSessions
                    )
                }

                if statsManager.stats.sessionsByType.isEmpty {
                    Text("Aún no has completado ninguna sesión")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.7))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                }
            }
        }
        .padding(24)
        .liquidGlassCard()
    }

    private var weeklyActivityCard: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Actividad Semanal")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            HStack(spacing: 8) {
                ForEach(0..<7) { day in
                    WeekDayBar(
                        day: getDayName(day),
                        hasActivity: statsManager.weekActivity[day],
                        isToday: day == getCurrentWeekDay()
                    )
                }
            }
        }
        .padding(24)
        .liquidGlassCard()
    }

    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Logros")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            VStack(spacing: 12) {
                AchievementCard(
                    icon: "star.fill",
                    title: "Primer Paso",
                    description: "Completa tu primera sesión",
                    isUnlocked: statsManager.stats.totalSessions >= 1,
                    color: .accentGold
                )

                AchievementCard(
                    icon: "flame.fill",
                    title: "Constante",
                    description: "Racha de 7 días",
                    isUnlocked: statsManager.stats.currentStreak >= 7,
                    color: .accentCoral
                )

                AchievementCard(
                    icon: "crown.fill",
                    title: "Maestro del Mindfulness",
                    description: "50 sesiones completadas",
                    isUnlocked: statsManager.stats.totalSessions >= 50,
                    color: .mindfulPurple
                )

                AchievementCard(
                    icon: "timer",
                    title: "Maratonista Mental",
                    description: "1000 minutos totales",
                    isUnlocked: statsManager.stats.totalMinutes >= 1000,
                    color: .successGreen
                )
            }
        }
    }

    private func getDayName(_ index: Int) -> String {
        let days = ["D", "L", "M", "M", "J", "V", "S"]
        return days[index]
    }

    private func getCurrentWeekDay() -> Int {
        let weekday = Calendar.current.component(.weekday, from: Date())
        return (weekday + 5) % 7 // Adjust to start on Sunday
    }
}

// MARK: - Stats Manager
class StatsManager: ObservableObject {
    @Published var stats: UserStats
    @Published var weekActivity: [Bool] = Array(repeating: false, count: 7)

    var achievementsUnlocked: Int {
        var count = 0
        if stats.totalSessions >= 1 { count += 1 }
        if stats.currentStreak >= 7 { count += 1 }
        if stats.totalSessions >= 50 { count += 1 }
        if stats.totalMinutes >= 1000 { count += 1 }
        return count
    }

    init() {
        // Load from UserDefaults or initialize with sample data
        if let data = UserDefaults.standard.data(forKey: "userStats"),
           let decoded = try? JSONDecoder().decode(UserStats.self, from: data) {
            self.stats = decoded
        } else {
            // Sample data for preview
            var sampleStats = UserStats()
            sampleStats.totalSessions = 23
            sampleStats.totalMinutes = 287
            sampleStats.currentStreak = 5
            sampleStats.longestStreak = 12
            sampleStats.sessionsByType = [
                "Meditación": 12,
                "Respiración": 8,
                "Sueño": 3
            ]
            self.stats = sampleStats
        }

        // Generate sample week activity
        self.weekActivity = (0..<7).map { _ in Bool.random() }
    }

    func saveStats() {
        if let encoded = try? JSONEncoder().encode(stats) {
            UserDefaults.standard.set(encoded, forKey: "userStats")
        }
    }
}

// MARK: - Supporting Views
struct StatCard: View {
    let icon: String
    let value: String
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)

            Text(value)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            Text(label)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity)
        .frame(height: 120)
        .liquidGlass(cornerRadius: 20)
    }
}

struct SessionTypeRow: View {
    let type: String
    let count: Int
    let total: Int

    var percentage: Double {
        total > 0 ? Double(count) / Double(total) : 0
    }

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text(type)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)

                Spacer()

                Text("\(count)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(.mindfulBlue)
            }

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.white.opacity(0.2))
                        .frame(height: 8)

                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(
                                colors: [.mindfulBlue, .mindfulPurple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * percentage, height: 8)
                }
            }
            .frame(height: 8)
        }
    }
}

struct WeekDayBar: View {
    let day: String
    let hasActivity: Bool
    let isToday: Bool

    var body: some View {
        VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    hasActivity
                        ? LinearGradient(
                            colors: [.successGreen, .mindfulBlue],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        : LinearGradient(
                            colors: [Color.white.opacity(0.2), Color.white.opacity(0.1)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                )
                .frame(height: 60)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(
                            isToday ? Color.white : Color.clear,
                            lineWidth: 2
                        )
                )

            Text(day)
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundColor(.white.opacity(isToday ? 1.0 : 0.7))
        }
        .frame(maxWidth: .infinity)
    }
}

struct AchievementCard: View {
    let icon: String
    let title: String
    let description: String
    let isUnlocked: Bool
    let color: Color

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 32))
                .foregroundColor(isUnlocked ? color : .white.opacity(0.3))
                .frame(width: 60, height: 60)
                .background(
                    Circle()
                        .fill(isUnlocked ? color.opacity(0.2) : Color.white.opacity(0.1))
                )

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(isUnlocked ? .white : .white.opacity(0.5))

                Text(description)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(isUnlocked ? .white.opacity(0.8) : .white.opacity(0.4))
            }

            Spacer()

            if isUnlocked {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.successGreen)
            } else {
                Image(systemName: "lock.fill")
                    .font(.system(size: 20))
                    .foregroundColor(.white.opacity(0.3))
            }
        }
        .padding(20)
        .liquidGlass(cornerRadius: 20)
        .opacity(isUnlocked ? 1.0 : 0.6)
    }
}

#Preview {
    StatsView()
}
