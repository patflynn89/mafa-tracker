import SwiftUI

struct ProgressRing: View {
    let progress: Double
    let spent: Decimal
    let total: Decimal

    private var remaining: Decimal {
        max(total - spent, 0)
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(AppColors.surface, lineWidth: 14)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [AppColors.neonCyan, AppColors.electricPurple, AppColors.hotPink]),
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 14, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: AppColors.neonCyan.opacity(0.5), radius: 12, x: 0, y: 0)

            VStack(spacing: 4) {
                Text("€\(NSDecimalNumber(decimal: remaining).doubleValue, specifier: "%.2f")")
                    .font(.system(.title, design: .monospaced))
                    .fontWeight(.bold)
                    .glowText()

                Text("remaining")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundStyle(AppColors.textSecondary)
            }
        }
        .frame(width: 200, height: 200)
    }
}

#Preview {
    ProgressRing(progress: 0.35, spent: 17.50, total: 50)
        .preferredColorScheme(.dark)
        .padding()
        .background(AppColors.background)
}