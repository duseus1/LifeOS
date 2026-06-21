import Foundation

struct CalorieEntry: Identifiable {
    let id: UUID
    var date: Date
    var caloriesConsumed: Double
    var caloriesBurned: Double
    var foodItems: [String]

    var netCalories: Double {
        caloriesConsumed - caloriesBurned
    }

    init(caloriesConsumed: Double = 0, caloriesBurned: Double = 0, foodItems: [String] = [], date: Date = .now) {
        self.id = UUID()
        self.date = date
        self.caloriesConsumed = caloriesConsumed
        self.caloriesBurned = caloriesBurned
        self.foodItems = foodItems
    }
}
