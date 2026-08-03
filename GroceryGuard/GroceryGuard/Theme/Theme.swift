import SwiftUI

struct AppColors {
    static let background = Color(red: 0.04, green: 0.04, blue: 0.06)
    static let surface = Color(red: 0.08, green: 0.08, blue: 0.12)
    static let neonCyan = Color(red: 0.0, green: 1.0, blue: 0.87)
    static let hotPink = Color(red: 1.0, green: 0.18, blue: 0.67)
    static let electricPurple = Color(red: 0.56, green: 0.27, blue: 1.0)
    static let textPrimary = Color.white
    static let textSecondary = Color(white: 0.6)
    static let cardBorder = Color(red: 0.0, green: 1.0, blue: 0.87).opacity(0.3)
}

struct ThemeModifiers {
    static func neonCard(content: some View) -> some View {
        content
            .background(AppColors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(AppColors.cardBorder, lineWidth: 1)
            )
    }

    static func glowText(content: some View, color: Color = AppColors.neonCyan) -> some View {
        content
            .foregroundStyle(color)
            .shadow(color: color.opacity(0.6), radius: 8, x: 0, y: 0)
    }
}

extension View {
    func neonCard() -> some View {
        self
            .background(AppColors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(AppColors.cardBorder, lineWidth: 1)
            )
    }

    func glowText(color: Color = AppColors.neonCyan) -> some View {
        self
            .foregroundStyle(color)
            .shadow(color: color.opacity(0.6), radius: 8, x: 0, y: 0)
    }

    func scanlineOverlay() -> some View {
        self.overlay(
            GeometryReader { geo in
                Path { path in
                    for y in stride(from: 0, through: geo.size.height, by: 4) {
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: geo.size.width, y: y))
                    }
                }
                .stroke(Color.white.opacity(0.03), lineWidth: 0.5)
            }
        )
    }
}