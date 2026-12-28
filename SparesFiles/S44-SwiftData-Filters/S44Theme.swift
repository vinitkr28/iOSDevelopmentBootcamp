//
//  S44Theme.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Shared colors, gradients and small reusable components used by every S44 screen.
//

import SwiftUI

// MARK: - Theme

enum S44Theme {
    static let accent = Color(red: 0.55, green: 0.25, blue: 0.95)

    static let brandGradient = LinearGradient(
        colors: [Color(red: 0.55, green: 0.25, blue: 0.95), Color(red: 0.95, green: 0.30, blue: 0.60)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    private static let avatarPalette: [[Color]] = [
        [.purple, .pink],
        [.blue, .cyan],
        [.orange, .red],
        [.teal, .green],
        [.indigo, .purple],
        [.pink, .orange],
    ]

    /// Deterministic gradient per name, so an actor always keeps the same color.
    static func avatarGradient(for name: String) -> LinearGradient {
        let seed = name.unicodeScalars.reduce(0) { $0 + Int($1.value) }
        return LinearGradient(
            colors: avatarPalette[seed % avatarPalette.count],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    /// Background fill for rows inside a `Form`.
    static let formRow = Color(.secondarySystemGroupedBackground).opacity(0.9)
}

// MARK: - Genre styling

extension Genre {
    var colors: [Color] {
        switch self {
        case .action: return [.red, .orange]
        case .horror: return [.indigo, .purple]
        case .kids: return [.cyan, .blue]
        case .friction: return [.teal, .green]
        case .comedy: return [.orange, .yellow]
        }
    }

    var color: Color { colors[0] }

    var gradient: LinearGradient {
        LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }

    var icon: String {
        switch self {
        case .action: return "flame.fill"
        case .horror: return "moon.stars.fill"
        case .kids: return "teddybear.fill"
        case .friction: return "sparkles"
        case .comedy: return "face.smiling.fill"
        }
    }
}

// MARK: - Backgrounds

struct S44Background: View {
    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
            LinearGradient(
                colors: [.purple.opacity(0.28), .pink.opacity(0.16), .orange.opacity(0.14)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .ignoresSafeArea()
    }
}

/// Card background for rows in a plain `List` (leaves a gap between rows).
struct S44RowCard: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(Color(.secondarySystemGroupedBackground))
            .shadow(color: .black.opacity(0.08), radius: 4, y: 2)
            .padding(.vertical, 4)
            .padding(.horizontal, 2)
    }
}

// MARK: - Components

struct S44SectionHeader: View {
    let title: String
    let systemImage: String

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.subheadline.weight(.bold))
            .foregroundStyle(S44Theme.brandGradient)
            .textCase(nil)
    }
}

struct S44GenreIcon: View {
    let genre: Genre
    var size: CGFloat = 48

    var body: some View {
        Image(systemName: genre.icon)
            .font(.system(size: size * 0.45, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(genre.gradient, in: RoundedRectangle(cornerRadius: size * 0.3, style: .continuous))
            .shadow(color: genre.color.opacity(0.35), radius: 4, y: 2)
    }
}

struct S44GenreBadge: View {
    let genre: Genre

    var body: some View {
        Label(genre.title, systemImage: genre.icon)
            .font(.caption2.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(genre.gradient, in: Capsule())
    }
}

struct S44Avatar: View {
    let name: String
    var size: CGFloat = 44

    private var initials: String {
        name.split(separator: " ")
            .prefix(2)
            .compactMap { $0.first }
            .map { String($0) }
            .joined()
            .uppercased()
    }

    var body: some View {
        Text(initials)
            .font(.system(size: size * 0.38, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(S44Theme.avatarGradient(for: name), in: Circle())
            .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
    }
}

/// Horizontal, colorful genre chips. Tapping a chip selects it.
struct S44GenrePicker: View {
    @Binding var selection: Genre?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(Genre.allCases) { genre in
                    let isSelected = selection == genre
                    Button {
                        selection = isSelected ? nil : genre
                    } label: {
                        Label(genre.title, systemImage: genre.icon)
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .foregroundStyle(isSelected ? AnyShapeStyle(.white) : AnyShapeStyle(genre.color))
                            .background(
                                isSelected ? AnyShapeStyle(genre.gradient) : AnyShapeStyle(genre.color.opacity(0.15)),
                                in: Capsule()
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 4)
        }
    }
}

struct S44GradientButtonStyle: ButtonStyle {
    var gradient: LinearGradient = S44Theme.brandGradient

    func makeBody(configuration: ButtonStyleConfiguration) -> some View {
        StyledBody(configuration: configuration, gradient: gradient)
    }

    private struct StyledBody: View {
        let configuration: ButtonStyleConfiguration
        let gradient: LinearGradient
        @Environment(\.isEnabled) private var isEnabled

        var body: some View {
            configuration.label
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(gradient, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                .opacity(isEnabled ? (configuration.isPressed ? 0.8 : 1) : 0.45)
                .scaleEffect(configuration.isPressed ? 0.98 : 1)
        }
    }
}
