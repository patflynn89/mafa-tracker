import Foundation

enum ExpenseCategory: String, CaseIterable, Codable {
    case fruits = "Fruits"
    case vegetables = "Vegetables"
    case meat = "Meat"
    case dairy = "Dairy"
    case bread = "Bread"
    case drinks = "Drinks"
    case snacks = "Snacks"
    case other = "Other"
}