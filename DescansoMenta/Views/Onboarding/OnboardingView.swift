//
//  OnboardingView.swift
//  DescansoMenta
//
//  Beautiful onboarding experience with liquid glass design
//

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentPage = 0
    @State private var userName = ""
    @State private var showNameInput = false

    var body: some View {
        ZStack {
            // Animated background
            AnimatedGradientBackground()
                .ignoresSafeArea()

            // Floating particles
            FloatingParticlesView(
                particleCount: 20,
                colors: [.white.opacity(0.3), .mindfulPink.opacity(0.4), .mindfulBlue.opacity(0.3)]
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                if !showNameInput {
                    TabView(selection: $currentPage) {
                        OnboardingPage(
                            character: .meditating,
                            title: "Encuentra tu paz interior",
                            description: "Meditaciones guiadas con inteligencia artificial personalizada",
                            color: .mindfulPurple
                        )
                        .tag(0)

                        OnboardingPage(
                            character: .breathing,
                            title: "Respira conscientemente",
                            description: "Ejercicios de respiración animados para reducir el estrés",
                            color: .mindfulBlue
                        )
                        .tag(1)

                        OnboardingPage(
                            character: .happy,
                            title: "Crece día a día",
                            description: "Seguimiento de tu progreso y recomendaciones inteligentes",
                            color: .accentGold
                        )
                        .tag(2)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .always))
                    .indexViewStyle(.page(backgroundDisplayMode: .always))

                    // Navigation buttons
                    HStack(spacing: 20) {
                        if currentPage > 0 {
                            Button("Atrás") {
                                withAnimation(.spring()) {
                                    currentPage -= 1
                                }
                            }
                            .buttonStyle(LiquidGlassButtonStyle())
                        }

                        Spacer()

                        Button(currentPage == 2 ? "Comenzar" : "Siguiente") {
                            withAnimation(.spring()) {
                                if currentPage < 2 {
                                    currentPage += 1
                                } else {
                                    showNameInput = true
                                }
                            }
                        }
                        .buttonStyle(LiquidGlassButtonStyle(isProminent: true))
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 50)
                } else {
                    nameInputView
                }
            }
        }
    }

    private var nameInputView: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 20) {
                SketchCharacter(type: .calm)
                    .frame(height: 120)
                    .springAppear(delay: 0.2)

                Text("¿Cómo te llamas?")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .springAppear(delay: 0.4)

                Text("Personalizaremos tu experiencia")
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.8))
                    .springAppear(delay: 0.5)
            }

            VStack(spacing: 20) {
                TextField("Tu nombre", text: $userName)
                    .font(.system(size: 20, weight: .medium, design: .rounded))
                    .padding(20)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(.ultraThinMaterial)
                    )
                    .foregroundColor(.white)
                    .accentColor(.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .strokeBorder(Color.white.opacity(0.3), lineWidth: 1)
                    )
                    .springAppear(delay: 0.6)

                Button(action: completeOnboarding) {
                    HStack {
                        Text("Empezar mi viaje")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))

                        Image(systemName: "arrow.right.circle.fill")
                            .font(.system(size: 20))
                    }
                }
                .buttonStyle(LiquidGlassButtonStyle(isProminent: true))
                .disabled(userName.trimmingCharacters(in: .whitespaces).isEmpty)
                .opacity(userName.trimmingCharacters(in: .whitespaces).isEmpty ? 0.5 : 1.0)
                .springAppear(delay: 0.7)
            }
            .padding(.horizontal, 30)

            Spacer()
        }
    }

    private func completeOnboarding() {
        let name = userName.trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty else { return }

        withAnimation(.spring()) {
            appState.completeOnboarding(name: name)
        }
    }
}

struct OnboardingPage: View {
    let character: SketchCharacter.CharacterType
    let title: String
    let description: String
    let color: Color

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            // Character illustration
            SketchCharacter(type: character)
                .frame(height: 200)
                .springAppear(delay: 0.2)

            VStack(spacing: 20) {
                Text(title)
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .springAppear(delay: 0.4)

                Text(description)
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .springAppear(delay: 0.6)
            }

            Spacer()
            Spacer()
        }
        .padding()
    }
}

#Preview {
    OnboardingView()
        .environmentObject(AppState())
}
