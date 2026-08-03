import Foundation
import SwiftData

@Model
final class Expense {
    var id: UUID
    var itemName: String
    var price: Decimal
    var category: String
    var date: Date
    var isScanned: Bool

    init(
        id: UUID = UUID(),
        itemName: String,
        price: Decimal,
        category: String,
        date: Date = .now,
        isScanned: Bool = false
    ) {
        self.id = id
        self.itemName = itemName
        self.price = price
        self.category = category
        self.date = date
        self.isScanned = isScanned
    }
}