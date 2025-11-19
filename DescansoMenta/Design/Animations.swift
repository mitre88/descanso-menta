//
//  Animations.swift
//  DescansoMenta
//
//  Custom animations and effects - Pencil sketch style
//

import SwiftUI

// MARK: - Pencil Drawing Animation
struct PencilDrawingShape: Shape {
    var progress: CGFloat
    var points: [CGPoint]

    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard !points.isEmpty else { return path }

        let drawPoints = Int(CGFloat(points.count) * progress)
        guard drawPoints > 0 else { return path }

        path.move(to: points[0])
        for i in 1..<min(drawPoints, points.count) {
            path.addLine(to: points[i])
        }

        return path
    }
}

// MARK: - Breathing Circle Animation
struct BreathingCircle: View {
    @State private var isExpanded = false
    @State private var opacity: Double = 0.3
    var color: Color = .mindfulBlue

    var body: some View {
        Circle()
            .strokeBorder(color, lineWidth: 3)
            .frame(width: isExpanded ? 250 : 100, height: isExpanded ? 250 : 100)
            .opacity(opacity)
            .animation(.easeInOut(duration: 4).repeatForever(autoreverses: true), value: isExpanded)
            .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true), value: opacity)
            .onAppear {
                isExpanded = true
                opacity = 0.8
            }
    }
}

// MARK: - Floating Particles
struct FloatingParticle: View {
    @State private var yOffset: CGFloat = 0
    @State private var xOffset: CGFloat = 0
    @State private var opacity: Double = 0

    let delay: Double
    let color: Color

    var body: some View {
        Circle()
            .fill(color)
            .frame(width: CGFloat.random(in: 4...12), height: CGFloat.random(in: 4...12))
            .offset(x: xOffset, y: yOffset)
            .opacity(opacity)
            .onAppear {
                withAnimation(
                    .easeInOut(duration: Double.random(in: 3...6))
                    .repeatForever(autoreverses: true)
                    .delay(delay)
                ) {
                    yOffset = CGFloat.random(in: -100...100)
                    xOffset = CGFloat.random(in: -50...50)
                    opacity = Double.random(in: 0.3...0.7)
                }
            }
    }
}

struct FloatingParticlesView: View {
    let particleCount: Int
    let colors: [Color]

    var body: some View {
        ZStack {
            ForEach(0..<particleCount, id: \.self) { index in
                FloatingParticle(
                    delay: Double(index) * 0.2,
                    color: colors.randomElement() ?? .white
                )
                .position(
                    x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                    y: CGFloat.random(in: 0...UIScreen.main.bounds.height)
                )
            }
        }
    }
}

// MARK: - Sketch Animation View
struct SketchAnimationView: View {
    @State private var drawProgress: CGFloat = 0
    let points: [CGPoint]
    let color: Color

    var body: some View {
        PencilDrawingShape(progress: drawProgress, points: points)
            .stroke(
                color,
                style: StrokeStyle(
                    lineWidth: 3,
                    lineCap: .round,
                    lineJoin: .round
                )
            )
            .onAppear {
                withAnimation(.easeInOut(duration: 2)) {
                    drawProgress = 1
                }
            }
    }
}

// MARK: - Meditation Mandala
struct MeditationMandala: View {
    @State private var rotation: Double = 0
    @State private var scale: CGFloat = 0.5

    var body: some View {
        ZStack {
            ForEach(0..<8) { index in
                RoundedRectangle(cornerRadius: 4)
                    .fill(
                        LinearGradient(
                            colors: [Color.mindfulPurple.opacity(0.6), Color.mindfulPink.opacity(0.3)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: 100, height: 20)
                    .offset(x: 50)
                    .rotationEffect(.degrees(Double(index) * 45))
            }
        }
        .rotationEffect(.degrees(rotation))
        .scaleEffect(scale)
        .onAppear {
            withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                rotation = 360
            }
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                scale = 1.0
            }
        }
    }
}

// MARK: - Pulse Effect
struct PulseEffect: ViewModifier {
    @State private var isPulsing = false

    func body(content: Content) -> some View {
        content
            .scaleEffect(isPulsing ? 1.05 : 1.0)
            .opacity(isPulsing ? 0.8 : 1.0)
            .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: isPulsing)
            .onAppear {
                isPulsing = true
            }
    }
}

extension View {
    func pulse() -> some View {
        self.modifier(PulseEffect())
    }
}

// MARK: - Spring Animation
struct SpringAnimationModifier: ViewModifier {
    @State private var animate = false
    let delay: Double

    func body(content: Content) -> some View {
        content
            .offset(y: animate ? 0 : 20)
            .opacity(animate ? 1 : 0)
            .onAppear {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(delay)) {
                    animate = true
                }
            }
    }
}

extension View {
    func springAppear(delay: Double = 0) -> some View {
        self.modifier(SpringAnimationModifier(delay: delay))
    }
}

// MARK: - Sketch Character Views
struct SketchCharacter: View {
    let type: CharacterType
    @State private var isAnimating = false

    enum CharacterType {
        case meditating, breathing, happy, calm
    }

    var body: some View {
        ZStack {
            switch type {
            case .meditating:
                meditatingCharacter
            case .breathing:
                breathingCharacter
            case .happy:
                happyCharacter
            case .calm:
                calmCharacter
            }
        }
        .scaleEffect(isAnimating ? 1.0 : 0.8)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                isAnimating = true
            }
        }
    }

    private var meditatingCharacter: some View {
        // Simple sketch of person meditating
        ZStack {
            // Head
            Circle()
                .strokeBorder(Color.white, lineWidth: 2)
                .frame(width: 40, height: 40)
                .offset(y: -30)

            // Body
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(Color.white, lineWidth: 2)
                .frame(width: 60, height: 50)

            // Legs crossed
            Path { path in
                path.move(to: CGPoint(x: -20, y: 25))
                path.addLine(to: CGPoint(x: -30, y: 40))
                path.move(to: CGPoint(x: 20, y: 25))
                path.addLine(to: CGPoint(x: 30, y: 40))
            }
            .stroke(Color.white, lineWidth: 2)
        }
    }

    private var breathingCharacter: some View {
        Circle()
            .fill(AppGradients.breathing)
            .frame(width: 80, height: 80)
            .overlay(
                Circle()
                    .strokeBorder(Color.white, lineWidth: 2)
            )
    }

    private var happyCharacter: some View {
        ZStack {
            Circle()
                .fill(Color.accentGold.opacity(0.3))
                .frame(width: 80, height: 80)

            // Smiley face
            Path { path in
                path.addArc(
                    center: CGPoint(x: 0, y: 5),
                    radius: 20,
                    startAngle: .degrees(0),
                    endAngle: .degrees(180),
                    clockwise: false
                )
            }
            .stroke(Color.white, lineWidth: 3)

            // Eyes
            HStack(spacing: 20) {
                Circle().fill(Color.white).frame(width: 6, height: 6)
                Circle().fill(Color.white).frame(width: 6, height: 6)
            }
            .offset(y: -10)
        }
    }

    private var calmCharacter: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 40)
                .fill(Color.meditationCalm.opacity(0.3))
                .frame(width: 80, height: 100)

            VStack(spacing: 4) {
                ForEach(0..<3) { _ in
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.white)
                        .frame(width: 40, height: 3)
                }
            }
        }
    }
}
