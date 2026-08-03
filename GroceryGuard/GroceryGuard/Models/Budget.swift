import Foundation
import SwiftData

@Model
final class Budget {
    var id: UUID
    var weeklyAmount: Decimal
    var weekStartDate: Date

    init(
        id: UUID = UUID(),
        weeklyAmount: Decimal = 50,
        weekStartDate: Date = .now
    ) {
        self.id = id
        self.weeklyAmount = weeklyAmount
        self.weekStartDate = weekStartDate
    }
}