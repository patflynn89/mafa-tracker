import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Query private var budgets: [Budget]

    @State private var amountText: String = ""

    private var currentBudget: Budget? { budgets.first }

    private var isValid: Bool {
        (Decimal(string: amountText, locale: .current) ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Weekly Budget (€)")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                        TextField("50.00", text: $amountText)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.plain)
                            .font(.system(.title, design: .monospaced))
                            .foregroundStyle(AppColors.neonCyan)
                            .padding()
                            .background(AppColors.surface)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(AppColors.cardBorder, lineWidth: 1)
                            )
                    }

                    Text("This is your spending limit for the week. The dashboard ring and daily budget are calculated from it.")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(AppColors.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    Button(action: save) {
                        Text("Save Budget")
                            .font(.system(.headline, design: .monospaced))
                            .foregroundStyle(AppColors.background)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [AppColors.neonCyan, AppColors.electricPurple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(!isValid)
                    .opacity(isValid ? 1 : 0.4)

                    Spacer()
                }
                .padding(24)
            }
            .background(AppColors.background)
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(AppColors.neonCyan)
                }
            }
            .onAppear {
                amountText = format(currentBudget?.weeklyAmount ?? 50)
            }
        }
        .preferredColorScheme(.dark)
    }

    private func save() {
        guard let amount = Decimal(string: amountText, locale: .current), amount > 0 else { return }
        if let budget = currentBudget {
            budget.weeklyAmount = amount
        } else {
            modelContext.insert(Budget(weeklyAmount: amount))
        }
        dismiss()
    }

    private func format(_ value: Decimal) -> String {
        String(format: "%.2f", NSDecimalNumber(decimal: value).doubleValue)
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: [Expense.self, Budget.self], inMemory: true)
        .preferredColorScheme(.dark)
}
