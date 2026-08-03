import SwiftUI
import SwiftData

struct HistoryView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Expense.date, order: .reverse) private var expenses: [Expense]

    var body: some View {
        NavigationStack {
            Group {
                if expenses.isEmpty {
                    VStack(spacing: 12) {
                        Text("No expenses yet")
                            .font(.system(.title2, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                        Text("Add your first expense from the Add tab")
                            .font(.system(.subheadline, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                    }
                    .frame(maxHeight: .infinity)
                } else {
                    List {
                        ForEach(expenses) { expense in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(expense.itemName)
                                        .font(.system(.body, design: .monospaced))
                                        .foregroundStyle(AppColors.textPrimary)
                                    HStack(spacing: 8) {
                                        Text(expense.category)
                                            .font(.system(.caption, design: .monospaced))
                                            .foregroundStyle(AppColors.electricPurple)
                                        Text(expense.date.formatted(date: .abbreviated, time: .omitted))
                                            .font(.system(.caption, design: .monospaced))
                                            .foregroundStyle(AppColors.textSecondary)
                                    }
                                }

                                Spacer()

                                Text("€\(NSDecimalNumber(decimal: expense.price).doubleValue, specifier: "%.2f")")
                                    .font(.system(.body, design: .monospaced))
                                    .foregroundStyle(AppColors.neonCyan)
                            }
                            .padding(.vertical, 4)
                            .listRowBackground(AppColors.surface)
                        }
                        .onDelete(perform: deleteExpenses)
                    }
                    .scrollContentBackground(.hidden)
                }
            }
            .background(AppColors.background)
            .navigationTitle("History")
        }
    }

    private func deleteExpenses(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(expenses[index])
        }
    }
}

#Preview {
    HistoryView()
        .modelContainer(for: [Expense.self, Budget.self], inMemory: true)
        .preferredColorScheme(.dark)
}