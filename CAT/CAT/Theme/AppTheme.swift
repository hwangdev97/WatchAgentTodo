import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case standard
    case ocean
    case forest
    case sunset
    case lavender

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .standard: "Standard"
        case .ocean: "Ocean"
        case .forest: "Forest"
        case .sunset: "Sunset"
        case .lavender: "Lavender"
        }
    }

    var iconName: String {
        switch self {
        case .standard: "circle.lefthalf.filled"
        case .ocean: "water.waves"
        case .forest: "leaf.fill"
        case .sunset: "sun.horizon.fill"
        case .lavender: "sparkles"
        }
    }

    // MARK: - Background

    var backgroundColor: Color {
        switch self {
        case .standard: .clear
        case .ocean: Color(red: 0.04, green: 0.09, blue: 0.16)
        case .forest: Color(red: 0.04, green: 0.10, blue: 0.06)
        case .sunset: Color(red: 0.16, green: 0.08, blue: 0.04)
        case .lavender: Color(red: 0.10, green: 0.06, blue: 0.14)
        }
    }

    var sidebarColor: Color {
        switch self {
        case .standard: .clear
        case .ocean: Color(red: 0.03, green: 0.07, blue: 0.13)
        case .forest: Color(red: 0.03, green: 0.08, blue: 0.05)
        case .sunset: Color(red: 0.13, green: 0.06, blue: 0.03)
        case .lavender: Color(red: 0.08, green: 0.05, blue: 0.11)
        }
    }

    var backgroundImageName: String? {
        switch self {
        case .standard: nil
        case .ocean: "ocean_bg"
        case .forest: "forest_bg"
        case .sunset: "sunset_bg"
        case .lavender: "lavender_bg"
        }
    }

    // MARK: - Accent & Tint

    var accentColor: Color {
        switch self {
        case .standard: .blue
        case .ocean: Color(red: 0.30, green: 0.70, blue: 0.95)
        case .forest: Color(red: 0.30, green: 0.78, blue: 0.47)
        case .sunset: Color(red: 0.95, green: 0.55, blue: 0.30)
        case .lavender: Color(red: 0.68, green: 0.50, blue: 0.90)
        }
    }

    var tintColor: Color { accentColor }

    // MARK: - Status Colors

    var completedColor: Color {
        switch self {
        case .standard: .green
        case .ocean: Color(red: 0.30, green: 0.85, blue: 0.75)
        case .forest: Color(red: 0.40, green: 0.85, blue: 0.45)
        case .sunset: Color(red: 0.95, green: 0.80, blue: 0.30)
        case .lavender: Color(red: 0.70, green: 0.60, blue: 0.95)
        }
    }

    var pendingBadgeColor: Color {
        switch self {
        case .standard: .red
        case .ocean: Color(red: 0.95, green: 0.50, blue: 0.35)
        case .forest: Color(red: 0.80, green: 0.40, blue: 0.30)
        case .sunset: Color(red: 0.90, green: 0.30, blue: 0.25)
        case .lavender: Color(red: 0.90, green: 0.40, blue: 0.55)
        }
    }

    var errorColor: Color {
        switch self {
        case .standard: .red
        case .ocean: Color(red: 0.95, green: 0.40, blue: 0.40)
        case .forest: Color(red: 0.85, green: 0.35, blue: 0.30)
        case .sunset: Color(red: 0.90, green: 0.30, blue: 0.25)
        case .lavender: Color(red: 0.90, green: 0.35, blue: 0.50)
        }
    }

    var warningColor: Color {
        switch self {
        case .standard: .yellow
        case .ocean: Color(red: 0.95, green: 0.75, blue: 0.30)
        case .forest: Color(red: 0.85, green: 0.75, blue: 0.25)
        case .sunset: Color(red: 0.95, green: 0.65, blue: 0.25)
        case .lavender: Color(red: 0.90, green: 0.70, blue: 0.40)
        }
    }

    // MARK: - Text Colors

    var primaryText: Color {
        switch self {
        case .standard: .primary
        case .ocean: Color(white: 0.92)
        case .forest: Color(white: 0.90)
        case .sunset: Color(white: 0.92)
        case .lavender: Color(white: 0.92)
        }
    }

    var secondaryText: Color {
        switch self {
        case .standard: .secondary
        case .ocean: Color(white: 0.65)
        case .forest: Color(white: 0.62)
        case .sunset: Color(white: 0.65)
        case .lavender: Color(white: 0.65)
        }
    }

    var tertiaryText: Color {
        switch self {
        case .standard: Color.primary.opacity(0.3)
        case .ocean: Color(white: 0.45)
        case .forest: Color(white: 0.42)
        case .sunset: Color(white: 0.45)
        case .lavender: Color(white: 0.45)
        }
    }

    // MARK: - Helpers

    var isCustom: Bool { self != .standard }

    var previewColors: [Color] {
        [backgroundColor == .clear ? Color(.windowBackgroundColor) : backgroundColor,
         accentColor, completedColor]
    }
}
