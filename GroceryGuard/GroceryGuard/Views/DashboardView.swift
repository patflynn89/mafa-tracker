import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query private var expenses: [Expense]
    @Query private var budgets: [Budget]
    @State private var showingSettings = false

    private var weeklyBudget: Decimal {
        budgets.first?.weeklyAmount ?? 50
    }

    private var weekExpenses: [Expense] {
        let calendar = Calendar.current
        let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: .now))!
        let weekEnd = calendar.date(byAdding: .day, value: 7, to: weekStart)!
        return expenses.filter { $0.date >= weekStart && $0.date < weekEnd }
    }

    private var totalSpent: Decimal {
        weekExpenses.reduce(0) { $0 + $1.price }
    }

    private var progress: Double {
        guard weeklyBudget > 0 else { return 0 }
        return Double(truncating: NSDecimalNumber(decimal: totalSpent / weeklyBudget))
    }

    private var dailyBudget: Decimal {
        let calendar = Calendar.current
        let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: .now))!
        let weekEnd = calendar.date(byAdding: .day, value: 7, to: weekStart)!
        let daysLeft = calendar.dateComponents([.day], from: .now, to: weekEnd).day ?? 0
        guard daysLeft > 0 else { return 0 }
        return max(weeklyBudget - totalSpent, 0) / Decimal(daysLeft)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    ProgressRing(
                        progress: min(progress, 1),
                        spent: totalSpent,
                        total: weeklyBudget
                    )
                    .padding(.top, 32)

                    VStack(spacing: 8) {
                        HStack {
                            Text("Daily Budget")
                                .font(.system(.subheadline, design: .monospaced))
                                .foregroundStyle(AppColors.textSecondary)
                            Spacer()
                            Text("€\(NSDecimalNumber(decimal: dailyBudget).doubleValue, specifier: "%.2f")")
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(AppColors.textPrimary)
                        }

                        HStack {
                            Text("Week Budget")
                                .font(.system(.subheadline, design: .monospaced))
                                .foregroundStyle(AppColors.textSecondary)
                            Spacer()
                            Text("€\(NSDecimalNumber(decimal: weeklyBudget).doubleValue, specifier: "%.2f")")
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(AppColors.textPrimary)
                        }

                        HStack {
                            Text("Spent")
                                .font(.system(.subheadline, design: .monospaced))
                                .foregroundStyle(AppColors.textSecondary)
                            Spacer()
                            Text("€\(NSDecimalNumber(decimal: totalSpent).doubleValue, specifier: "%.2f")")
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(AppColors.hotPink)
                        }
                    }
                    .padding()
                    .neonCard()
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recent Expenses")
                            .font(.system(.headline, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                            .padding(.horizontal)

                        ForEach(weekExpenses.sorted(by: { $0.date > $1.date }).prefix(5)) { expense in
                            HStack {
                                Circle()
                                    .fill(AppColors.neonCyan)
                                    .frame(width: 8, height: 8)
                                Text(expense.itemName)
                                    .font(.system(.body, design: .monospaced))
                                    .foregroundStyle(AppColors.textPrimary)
                                Spacer()
                                Text("€\(NSDecimalNumber(decimal: expense.price).doubleValue, specifier: "%.2f")")
                                    .font(.system(.body, design: .monospaced))
                                    .foregroundStyle(AppColors.neonCyan)
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                    .neonCard()
                    .padding(.horizontal)
                }
            }
            .background(AppColors.background)
            .navigationTitle("Dashboard")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                            .foregroundStyle(AppColors.neonCyan)
                    }
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
        }
    }
}

#Preview {
    DashboardView()
        .modelContainer(for: [Expense.self, Budget.self], inMemory: true)
        .preferredColorScheme(.dark)
}