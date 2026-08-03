import SwiftUI
import SwiftData

@main
struct GroceryGuardApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Expense.self, Budget.self])
        }
    }
}