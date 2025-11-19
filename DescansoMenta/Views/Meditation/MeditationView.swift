//
//  MeditationView.swift
//  DescansoMenta
//
//  Meditation module with AI-guided sessions
//

import SwiftUI

struct MeditationView: View {
    @State private var selectedDuration = 10
    @State private var isSessionActive = false
    @State private var remainingTime = 0
    @State private var sessionTimer: Timer?

    let durations = [5, 10, 15, 20, 30]

    var body: some View {
        ZStack {
            if !isSessionActive {
                meditationSetupView
            } else {
                activeSessionView
            }
        }
    }

    private var meditationSetupView: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 12) {
                    Text("Meditación Guiada")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .springAppear(delay: 0.1)

                    Text("Encuentra tu paz interior")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .springAppear(delay: 0.2)
                }
                .padding(.top, 20)

                // Meditation character
                SketchCharacter(type: .meditating)
                    .frame(height: 200)
                    .springAppear(delay: 0.3)

                // Duration selector
                durationSelectorView
                    .springAppear(delay: 0.4)

                // Meditation types
                meditationTypesView
                    .springAppear(delay: 0.5)

                // Start button
                Button(action: startSession) {
                    HStack {
                        Image(systemName: "play.fill")
                            .font(.system(size: 20))

                        Text("Comenzar Meditación")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(LiquidGlassButtonStyle(isProminent: true))
                .padding(.horizontal, 20)
                .springAppear(delay: 0.6)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
    }

    private var durationSelectorView: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Duración")
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundColor(.white)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(durations, id: \.self) { duration in
                        DurationChip(
                            duration: duration,
                            isSelected: selectedDuration == duration
                        ) {
                            withAnimation(.spring()) {
                                selectedDuration = duration
                            }
                        }
                    }
                }
            }
        }
    }

    private var meditationTypesView: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Tipos de Meditación")
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundColor(.white)

            VStack(spacing: 12) {
                MeditationTypeCard(
                    icon: "leaf.fill",
                    title: "Atención Plena",
                    description: "Observa tus pensamientos sin juzgar",
                    color: .meditationCalm
                )

                MeditationTypeCard(
                    icon: "heart.fill",
                    title: "Amor y Compasión",
                    description: "Cultiva bondad hacia ti y los demás",
                    color: .mindfulPink
                )

                MeditationTypeCard(
                    icon: "moon.stars.fill",
                    title: "Relajación Profunda",
                    description: "Libera tensión y encuentra calma",
                    color: .mindfulPurple
                )
            }
        }
    }

    private var activeSessionView: some View {
        VStack(spacing: 50) {
            Spacer()

            // Meditation mandala animation
            ZStack {
                MeditationMandala()
                    .frame(width: 250, height: 250)

                VStack(spacing: 12) {
                    Text(formatTime(remainingTime))
                        .font(.system(size: 56, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    Text("Respira profundo")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.9))
                }
            }

            // Session controls
            VStack(spacing: 20) {
                Text("Mantén tu atención en la respiración")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                Button(action: endSession) {
                    HStack {
                        Image(systemName: "stop.fill")
                        Text("Finalizar")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                    }
                }
                .buttonStyle(LiquidGlassButtonStyle())
            }

            Spacer()
        }
        .padding()
    }

    private func startSession() {
        remainingTime = selectedDuration * 60
        isSessionActive = true

        sessionTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if remainingTime > 0 {
                remainingTime -= 1
            } else {
                endSession()
            }
        }
    }

    private func endSession() {
        sessionTimer?.invalidate()
        sessionTimer = nil
        withAnimation(.spring()) {
            isSessionActive = false
        }
    }

    private func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d", minutes, remainingSeconds)
    }
}

struct DurationChip: View {
    let duration: Int
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text("\(duration)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text("min")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.8))
            }
            .frame(width: 80, height: 80)
            .background(
                ZStack {
                    if isSelected {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(AppGradients.primary)
                    } else {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(.ultraThinMaterial)
                    }

                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(
                            Color.white.opacity(isSelected ? 0.8 : 0.3),
                            lineWidth: isSelected ? 2 : 1
                        )
                }
            )
        }
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.spring(), value: isSelected)
    }
}

struct MeditationTypeCard: View {
    let icon: String
    let title: String
    let description: String
    let color: Color

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)
                .frame(width: 50, height: 50)
                .background(
                    Circle()
                        .fill(color.opacity(0.2))
                )

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)

                Text(description)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.8))
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.5))
        }
        .padding(20)
        .liquidGlass(cornerRadius: 20)
    }
}

#Preview {
    MeditationView()
}
