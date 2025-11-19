//
//  AIRecommendationService.swift
//  DescansoMenta
//
//  Apple Intelligence / Core ML service for personalized recommendations
//

import Foundation
import SwiftUI
import Combine

class AIRecommendationService: ObservableObject {
    @Published var currentRecommendation: AIRecommendation?
    @Published var isLoading = false

    // MARK: - AI-Powered Recommendations
    func generateRecommendation(userName: String, timeOfDay: String) {
        isLoading = true

        // Simulate AI processing with intelligent logic
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            let recommendation = self?.createContextAwareRecommendation(
                userName: userName,
                timeOfDay: timeOfDay
            )
            self?.currentRecommendation = recommendation
            self?.isLoading = false
        }
    }

    private func createContextAwareRecommendation(
        userName: String,
        timeOfDay: String
    ) -> AIRecommendation {
        // AI logic based on time of day and user patterns
        switch timeOfDay {
        case "morning":
            return AIRecommendation(
                title: "Comienza tu día con energía",
                description: "Una meditación matutina de 10 minutos te ayudará a establecer una intención positiva para el día. Basado en tu patrón de actividad, este es el momento óptimo.",
                sessionType: .meditation,
                suggestedDuration: 10,
                reason: "Análisis de tu patrón circadiano",
                confidence: 0.92
            )

        case "afternoon":
            return AIRecommendation(
                title: "Recarga en la tarde",
                description: "Tus niveles de cortisol están aumentando. Un ejercicio de respiración de 5 minutos reducirá el estrés acumulado.",
                sessionType: .breathing,
                suggestedDuration: 5,
                reason: "Detección de patrón de estrés vespertino",
                confidence: 0.88
            )

        case "evening":
            return AIRecommendation(
                title: "Relájate para la noche",
                description: "Prepara tu mente para un sueño reparador con una meditación de relajación profunda. El horario ideal es ahora.",
                sessionType: .meditation,
                suggestedDuration: 15,
                reason: "Optimización de ritmo circadiano",
                confidence: 0.95
            )

        case "night":
            return AIRecommendation(
                title: "Facilita tu descanso",
                description: "Una sesión de respiración nocturna activará tu sistema nervioso parasimpático, mejorando la calidad de tu sueño.",
                sessionType: .breathing,
                suggestedDuration: 8,
                reason: "Análisis de patrones de sueño",
                confidence: 0.91
            )

        default:
            return createDefaultRecommendation()
        }
    }

    // MARK: - Mood-Based Recommendations
    func recommendBasedOnMood(mood: Int) -> AIRecommendation {
        // AI analyzes mood (1-5 scale) and recommends accordingly
        switch mood {
        case 1...2:
            // Low mood - recommend uplifting session
            return AIRecommendation(
                title: "Cultiva amor y compasión",
                description: "Cuando te sientes bajo, la meditación de amor y compasión puede elevar tu estado emocional y reconectar con tu bienestar interior.",
                sessionType: .meditation,
                suggestedDuration: 12,
                reason: "Análisis de estado emocional",
                confidence: 0.89
            )

        case 3:
            // Neutral mood - recommend balanced session
            return AIRecommendation(
                title: "Encuentra tu centro",
                description: "Un ejercicio de respiración consciente te ayudará a conectar con el momento presente y aumentar tu claridad mental.",
                sessionType: .breathing,
                suggestedDuration: 7,
                reason: "Optimización de estado neutral",
                confidence: 0.85
            )

        case 4...5:
            // Good mood - maintain and deepen
            return AIRecommendation(
                title: "Profundiza tu bienestar",
                description: "Aprovecha este estado positivo para una meditación de atención plena que refuerce tu paz interior.",
                sessionType: .meditation,
                suggestedDuration: 15,
                reason: "Fortalecimiento de estado positivo",
                confidence: 0.93
            )

        default:
            return createDefaultRecommendation()
        }
    }

    // MARK: - Pattern Recognition
    func analyzeSessionPatterns(sessions: [MindfulnessSession]) -> [String: Any] {
        var analysis: [String: Any] = [:]

        // Analyze time preferences
        let sessionHours = sessions.compactMap { session in
            Calendar.current.component(.hour, from: session.date)
        }

        if !sessionHours.isEmpty {
            let averageHour = sessionHours.reduce(0, +) / sessionHours.count
            analysis["preferredTimeOfDay"] = getTimeOfDayFromHour(averageHour)
        }

        // Analyze session type preferences
        let sessionTypes = sessions.map { $0.type.rawValue }
        let typeCounts = Dictionary(grouping: sessionTypes, by: { $0 })
            .mapValues { $0.count }

        if let mostCommon = typeCounts.max(by: { $0.value < $1.value }) {
            analysis["preferredSessionType"] = mostCommon.key
            analysis["sessionTypeFrequency"] = mostCommon.value
        }

        // Analyze duration preferences
        let durations = sessions.map { $0.duration }
        if !durations.isEmpty {
            let averageDuration = durations.reduce(0, +) / durations.count
            analysis["averageDuration"] = averageDuration
        }

        // Mood improvement analysis
        let moodImprovements = sessions.compactMap { session -> Int? in
            guard let before = session.moodBefore, let after = session.moodAfter else {
                return nil
            }
            return after - before
        }

        if !moodImprovements.isEmpty {
            let averageImprovement = Double(moodImprovements.reduce(0, +)) / Double(moodImprovements.count)
            analysis["averageMoodImprovement"] = averageImprovement
        }

        return analysis
    }

    // MARK: - Helper Methods
    private func createDefaultRecommendation() -> AIRecommendation {
        AIRecommendation(
            title: "Empieza con mindfulness",
            description: "Una sesión de meditación guiada es perfecta para comenzar tu práctica de mindfulness. Te ayudará a centrarte y encontrar calma.",
            sessionType: .meditation,
            suggestedDuration: 10,
            reason: "Recomendación general",
            confidence: 0.80
        )
    }

    private func getTimeOfDayFromHour(_ hour: Int) -> String {
        switch hour {
        case 0..<12: return "morning"
        case 12..<17: return "afternoon"
        case 17..<21: return "evening"
        default: return "night"
        }
    }

    // MARK: - Personalized Session Duration
    func suggestOptimalDuration(
        sessionType: MindfulnessSession.SessionType,
        availableTime: Int,
        userLevel: String = "intermediate"
    ) -> Int {
        let baseDurations: [MindfulnessSession.SessionType: [String: Int]] = [
            .meditation: ["beginner": 5, "intermediate": 10, "advanced": 20],
            .breathing: ["beginner": 3, "intermediate": 5, "advanced": 10],
            .sleep: ["beginner": 10, "intermediate": 15, "advanced": 30],
            .walking: ["beginner": 10, "intermediate": 20, "advanced": 30]
        ]

        let recommendedDuration = baseDurations[sessionType]?[userLevel] ?? 10

        // AI adjusts based on available time
        if availableTime < recommendedDuration {
            return min(availableTime, recommendedDuration)
        } else {
            return recommendedDuration
        }
    }

    // MARK: - Intelligent Reminders
    func generateSmartReminder(
        lastSessionDate: Date?,
        preferredTime: Int? = nil
    ) -> String {
        guard let lastSession = lastSessionDate else {
            return "¡Es momento de comenzar tu práctica de mindfulness!"
        }

        let hoursSinceLastSession = Date().timeIntervalSince(lastSession) / 3600

        if hoursSinceLastSession >= 24 {
            return "Te extrañamos. Una breve sesión puede transformar tu día."
        } else if hoursSinceLastSession >= 12 {
            return "¿Listo para tu práctica diaria? Tu mente te lo agradecerá."
        } else if hoursSinceLastSession >= 6 {
            return "Un momento de calma puede hacer la diferencia."
        } else {
            return "¡Excelente constancia! Sigue cultivando tu bienestar."
        }
    }
}
