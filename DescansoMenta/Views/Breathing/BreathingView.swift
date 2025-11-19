//
//  BreathingView.swift
//  DescansoMenta
//
//  Breathing exercises with beautiful animations
//

import SwiftUI

struct BreathingView: View {
    @State private var isBreathingActive = false
    @State private var breathingPhase: BreathingPhase = .inhale
    @State private var cycleCount = 0
    @State private var breathingTimer: Timer?

    enum BreathingPhase {
        case inhale, hold, exhale, rest

        var instruction: String {
            switch self {
            case .inhale: return "Inhala"
            case .hold: return "Sostén"
            case .exhale: return "Exhala"
            case .rest: return "Descansa"
            }
        }

        var duration: Double {
            switch self {
            case .inhale: return 4
            case .hold: return 4
            case .exhale: return 6
            case .rest: return 2
            }
        }

        var color: Color {
            switch self {
            case .inhale: return .breatheIn
            case .hold: return .mindfulPurple
            case .exhale: return .breatheOut
            case .rest: return .meditationCalm
            }
        }
    }

    var body: some View {
        ZStack {
            if !isBreathingActive {
                breathingSetupView
            } else {
                activeBreathingView
            }
        }
    }

    private var breathingSetupView: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 12) {
                    Text("Respiración Consciente")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .springAppear(delay: 0.1)

                    Text("Calma tu mente y cuerpo")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .springAppear(delay: 0.2)
                }
                .padding(.top, 20)

                // Breathing character
                SketchCharacter(type: .breathing)
                    .frame(height: 200)
                    .springAppear(delay: 0.3)

                // Breathing techniques
                breathingTechniquesView
                    .springAppear(delay: 0.4)

                // Benefits
                benefitsView
                    .springAppear(delay: 0.5)

                // Start button
                Button(action: startBreathing) {
                    HStack {
                        Image(systemName: "play.fill")
                            .font(.system(size: 20))

                        Text("Comenzar Ejercicio")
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

    private var breathingTechniquesView: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Técnicas")
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundColor(.white)

            VStack(spacing: 12) {
                BreathingTechniqueCard(
                    icon: "4.circle.fill",
                    title: "4-4-6 Respiración",
                    description: "Inhala 4s, sostén 4s, exhala 6s",
                    isRecommended: true
                )

                BreathingTechniqueCard(
                    icon: "square.fill",
                    title: "Respiración Cuadrada",
                    description: "4 segundos cada fase",
                    isRecommended: false
                )

                BreathingTechniqueCard(
                    icon: "moon.fill",
                    title: "Relajación Nocturna",
                    description: "Para mejor sueño",
                    isRecommended: false
                )
            }
        }
    }

    private var benefitsView: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Beneficios")
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundColor(.white)

            VStack(spacing: 12) {
                BenefitRow(icon: "heart.fill", text: "Reduce el estrés y ansiedad")
                BenefitRow(icon: "brain.head.profile", text: "Mejora la concentración")
                BenefitRow(icon: "moon.stars.fill", text: "Facilita el sueño")
            }
            .padding(20)
            .liquidGlassCard()
        }
    }

    private var activeBreathingView: some View {
        VStack(spacing: 60) {
            Spacer()

            // Cycle counter
            VStack(spacing: 8) {
                Text("Ciclo \(cycleCount)")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white.opacity(0.8))
            }

            // Animated breathing circle
            ZStack {
                // Outer rings
                ForEach(0..<3) { index in
                    BreathingRing(
                        phase: breathingPhase,
                        delay: Double(index) * 0.3
                    )
                }

                // Center circle with instruction
                VStack(spacing: 20) {
                    Text(breathingPhase.instruction)
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    Circle()
                        .fill(breathingPhase.color)
                        .frame(width: 20, height: 20)
                        .pulse()
                }
            }
            .frame(height: 350)

            // Phase indicator
            HStack(spacing: 30) {
                ForEach([BreathingPhase.inhale, .hold, .exhale, .rest], id: \.instruction) { phase in
                    VStack(spacing: 6) {
                        Circle()
                            .fill(phase == breathingPhase ? phase.color : Color.white.opacity(0.3))
                            .frame(width: 12, height: 12)

                        Text(phase.instruction)
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(phase == breathingPhase ? 1.0 : 0.5))
                    }
                }
            }

            // Stop button
            Button(action: stopBreathing) {
                HStack {
                    Image(systemName: "stop.fill")
                    Text("Finalizar")
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                }
            }
            .buttonStyle(LiquidGlassButtonStyle())

            Spacer()
        }
        .padding()
    }

    private func startBreathing() {
        cycleCount = 0
        breathingPhase = .inhale
        isBreathingActive = true
        advanceBreathingPhase()
    }

    private func stopBreathing() {
        breathingTimer?.invalidate()
        breathingTimer = nil
        withAnimation(.spring()) {
            isBreathingActive = false
        }
    }

    private func advanceBreathingPhase() {
        breathingTimer?.invalidate()

        breathingTimer = Timer.scheduledTimer(withTimeInterval: breathingPhase.duration, repeats: false) { _ in
            withAnimation(.easeInOut(duration: 0.8)) {
                switch breathingPhase {
                case .inhale:
                    breathingPhase = .hold
                case .hold:
                    breathingPhase = .exhale
                case .exhale:
                    breathingPhase = .rest
                case .rest:
                    breathingPhase = .inhale
                    cycleCount += 1
                }
            }
            advanceBreathingPhase()
        }
    }
}

struct BreathingRing: View {
    let phase: BreathingView.BreathingPhase
    let delay: Double

    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0.8

    var body: some View {
        Circle()
            .strokeBorder(
                phase.color,
                lineWidth: 3
            )
            .frame(width: 100, height: 100)
            .scaleEffect(scale)
            .opacity(opacity)
            .onChange(of: phase) { _, _ in
                animateRing()
            }
            .onAppear {
                animateRing()
            }
    }

    private func animateRing() {
        let targetScale: CGFloat = phase == .inhale ? 3.0 : phase == .exhale ? 1.5 : 2.2
        let targetOpacity: Double = phase == .exhale ? 0.2 : 0.6

        withAnimation(.easeInOut(duration: phase.duration).delay(delay)) {
            scale = targetScale
            opacity = targetOpacity
        }
    }
}

struct BreathingTechniqueCard: View {
    let icon: String
    let title: String
    let description: String
    let isRecommended: Bool

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(.breatheIn)
                .frame(width: 50)

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(title)
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)

                    if isRecommended {
                        Text("IA")
                            .font(.system(size: 10, weight: .bold, design: .rounded))
                            .foregroundColor(.accentGold)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(
                                Capsule()
                                    .fill(Color.accentGold.opacity(0.2))
                            )
                    }
                }

                Text(description)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.8))
            }

            Spacer()
        }
        .padding(20)
        .liquidGlass(cornerRadius: 20)
    }
}

struct BenefitRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(.successGreen)
                .frame(width: 24)

            Text(text)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.white)

            Spacer()
        }
    }
}

#Preview {
    BreathingView()
}
