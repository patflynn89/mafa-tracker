import SwiftUI
import SwiftData

struct AddExpenseView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var itemName: String = ""
    @State private var selectedCategory: ExpenseCategory = .other
    @State private var priceText: String = ""
    @State private var date: Date = .now
    @State private var showingAlert = false
    @State private var alertMessage = ""

    private var isValid: Bool {
        !itemName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !priceText.trimmingCharacters(in: .whitespaces).isEmpty &&
        (Decimal(string: priceText, locale: .current) ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Item Name")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                        TextField("e.g. Organic Milk", text: $itemName)
                            .textFieldStyle(.plain)
                            .font(.system(.body, design: .monospaced))
                            .foregroundStyle(AppColors.textPrimary)
                            .padding()
                            .background(AppColors.surface)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(AppColors.cardBorder, lineWidth: 1)
                            )
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Category")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                        Picker("Category", selection: $selectedCategory) {
                            ForEach(ExpenseCategory.allCases, id: \.self) { category in
                                Text(category.rawValue).tag(category)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(AppColors.neonCyan)
                        .padding()
                        .background(AppColors.surface)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(AppColors.cardBorder, lineWidth: 1)
                        )
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Price (€)")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                        TextField("0.00", text: $priceText)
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

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Date")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(AppColors.textSecondary)
                        DatePicker("Date", selection: $date, displayedComponents: .date)
                            .datePickerStyle(.compact)
                            .tint(AppColors.neonCyan)
                            .padding()
                            .background(AppColors.surface)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(AppColors.cardBorder, lineWidth: 1)
                            )
                    }

                    Button(action: saveExpense) {
                        Text("Save Expense")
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
                }
                .padding(24)
            }
            .background(AppColors.background)
            .navigationTitle("Add Expense")
            .alert("Expense Saved", isPresented: $showingAlert) {
                Button("OK") { clearForm() }
            } message: {
                Text(alertMessage)
            }
        }
    }

    private func saveExpense() {
        guard let price = Decimal(string: priceText, locale: .current), price > 0 else { return }
        let expense = Expense(
            itemName: itemName.trimmingCharacters(in: .whitespaces),
            price: price,
            category: selectedCategory.rawValue,
            date: date
        )
        modelContext.insert(expense)
        alertMessage = "€\(String(format: "%.2f", NSDecimalNumber(decimal: price).doubleValue)) for \(expense.itemName) added."
        showingAlert = true
    }

    private func clearForm() {
        itemName = ""
        priceText = ""
        selectedCategory = .other
        date = .now
    }
}

#Preview {
    AddExpenseView()
        .modelContainer(for: [Expense.self, Budget.self], inMemory: true)
        .preferredColorScheme(.dark)
}
