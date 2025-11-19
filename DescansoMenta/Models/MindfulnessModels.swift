//
//  MindfulnessModels.swift
//  DescansoMenta
//
//  Data models for the app
//

import Foundation
import SwiftUI

// MARK: - Mindfulness Session
struct MindfulnessSession: Identifiable, Codable {
    let id: UUID
    let type: SessionType
    let duration: Int // in minutes
    let date: Date
    let completed: Bool
    let moodBefore: Int? // 1-5 scale
    let moodAfter: Int? // 1-5 scale

    enum SessionType: String, Codable, CaseIterable {
        case meditation = "Meditación"
        case breathing = "Respiración"
        case sleep = "Sueño"
        case walking = "Caminar"

        var icon: String {
            switch self {
            case .meditation: return "brain.head.profile"
            case .breathing: return "wind"
            case .sleep: return "moon.stars.fill"
            case .walking: return "figure.walk"
            }
        }

        var color: Color {
            switch self {
            case .meditation: return .mindfulPurple
            case .breathing: return .breatheIn
            case .sleep: return .mindfulPink
            case .walking: return .successGreen
            }
        }
    }
}

// MARK: - AI Recommendation
struct AIRecommendation: Identifiable {
    let id: UUID
    let title: String
    let description: String
    let sessionType: MindfulnessSession.SessionType
    let suggestedDuration: Int
    let reason: String
    let confidence: Double // 0-1

    init(
        title: String,
        description: String,
        sessionType: MindfulnessSession.SessionType,
        suggestedDuration: Int,
        reason: String,
        confidence: Double = 0.85
    ) {
        self.id = UUID()
        self.title = title
        self.description = description
        self.sessionType = sessionType
        self.suggestedDuration = suggestedDuration
        self.reason = reason
        self.confidence = confidence
    }
}

// MARK: - User Stats
struct UserStats: Codable {
    var totalSessions: Int = 0
    var totalMinutes: Int = 0
    var currentStreak: Int = 0
    var longestStreak: Int = 0
    var sessionsByType: [String: Int] = [:]
    var lastSessionDate: Date?

    var averageSessionDuration: Int {
        totalSessions > 0 ? totalMinutes / totalSessions : 0
    }

    mutating func addSession(_ session: MindfulnessSession) {
        totalSessions += 1
        totalMinutes += session.duration

        let typeKey = session.type.rawValue
        sessionsByType[typeKey, default: 0] += 1

        updateStreak(sessionDate: session.date)
        lastSessionDate = session.date
    }

    private mutating func updateStreak(sessionDate: Date) {
        guard let lastDate = lastSessionDate else {
            currentStreak = 1
            longestStreak = max(longestStreak, 1)
            return
        }

        let calendar = Calendar.current
        let daysDifference = calendar.dateComponents([.day], from: lastDate, to: sessionDate).day ?? 0

        if daysDifference == 1 {
            currentStreak += 1
            longestStreak = max(longestStreak, currentStreak)
        } else if daysDifference > 1 {
            currentStreak = 1
        }
    }
}

// MARK: - Meditation Quote
struct MeditationQuote {
    let text: String
    let author: String

    static let quotes: [MeditationQuote] = [
        MeditationQuote(text: "La paz viene de dentro. No la busques fuera.", author: "Buda"),
        MeditationQuote(text: "El presente es el único momento que realmente tenemos.", author: "Thich Nhat Hanh"),
        MeditationQuote(text: "La meditación no es huir de la vida, es entrar en ella.", author: "Mindfulness"),
        MeditationQuote(text: "Respira. Deja ir. Y recuerda que este momento es el único que sabes que tienes con certeza.", author: "Oprah Winfrey"),
        MeditationQuote(text: "No puedes parar las olas, pero puedes aprender a surfear.", author: "Jon Kabat-Zinn"),
        MeditationQuote(text: "La felicidad no es algo hecho. Viene de tus propias acciones.", author: "Dalai Lama"),
        MeditationQuote(text: "El secreto de la salud para la mente y el cuerpo es vivir el momento presente sabiamente.", author: "Buda"),
        MeditationQuote(text: "La meditación es la lengua del alma y el lenguaje de nuestro espíritu.", author: "Jeremy Taylor")
    ]

    static func random() -> MeditationQuote {
        quotes.randomElement() ?? quotes[0]
    }
}

// MARK: - Breathing Pattern
struct BreathingPattern {
    let name: String
    let inhale: Int
    let hold: Int
    let exhale: Int
    let rest: Int
    let description: String

    static let patterns: [BreathingPattern] = [
        BreathingPattern(
            name: "4-4-6 Respiración",
            inhale: 4,
            hold: 4,
            exhale: 6,
            rest: 2,
            description: "Ideal para reducir el estrés y la ansiedad"
        ),
        BreathingPattern(
            name: "Respiración Cuadrada",
            inhale: 4,
            hold: 4,
            exhale: 4,
            rest: 4,
            description: "Perfecta para concentración y claridad mental"
        ),
        BreathingPattern(
            name: "Relajación Nocturna",
            inhale: 4,
            hold: 7,
            exhale: 8,
            rest: 0,
            description: "Ayuda a conciliar el sueño profundo"
        ),
        BreathingPattern(
            name: "Energizante",
            inhale: 2,
            hold: 2,
            exhale: 4,
            rest: 1,
            description: "Para aumentar energía y vitalidad"
        )
    ]
}
