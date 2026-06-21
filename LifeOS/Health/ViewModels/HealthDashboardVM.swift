import Foundation

class HealthDashboardVM: ObservableObject {
    @Published var calorieEntries: [CalorieEntry]
    @Published var workoutEntries: [WorkoutEntry]
    @Published var wellnessEntries: [WellnessEntry]
    @Published var selectedTab: HealthTab = .dashboard

    var todayCaloriesConsumed: Double {
        calorieEntries.filter { Calendar.current.isDateInToday($0.date) }.reduce(0) { $0 + $1.caloriesConsumed }
    }

    var todayCaloriesBurned: Double {
        calorieEntries.filter { Calendar.current.isDateInToday($0.date) }.reduce(0) { $0 + $1.caloriesBurned }
    }

    var todayWorkoutMinutes: Int {
        workoutEntries.filter { Calendar.current.isDateInToday($0.date) }.reduce(0) { $0 + $1.durationMinutes }
    }

    var todaySleepHours: Double {
        wellnessEntries.filter { Calendar.current.isDateInToday($0.date) }.reduce(0) { $0 + $1.sleepHours }
    }

    var todayWaterGlasses: Int {
        wellnessEntries.filter { Calendar.current.isDateInToday($0.date) }.reduce(0) { $0 + $1.waterGlasses }
    }

    init() {
        self.calorieEntries = []
        self.workoutEntries = []
        self.wellnessEntries = []
        loadMockData()
    }

    func addCalorieEntry(_ entry: CalorieEntry) {
        calorieEntries.append(entry)
    }

    func addWorkoutEntry(_ entry: WorkoutEntry) {
        workoutEntries.append(entry)
    }

    func addWellnessEntry(_ entry: WellnessEntry) {
        wellnessEntries.append(entry)
    }

    private func loadMockData() {
        calorieEntries = [
            CalorieEntry(caloriesConsumed: 650, caloriesBurned: 120, foodItems: ["Oatmeal", "Banana", "Coffee"]),
            CalorieEntry(caloriesConsumed: 850, caloriesBurned: 80, foodItems: ["Grilled Chicken Salad", "Water"]),
        ]
        workoutEntries = [
            WorkoutEntry(type: .running, durationMinutes: 30, caloriesBurned: 320),
            WorkoutEntry(type: .strength, durationMinutes: 45, caloriesBurned: 280),
        ]
        wellnessEntries = [
            WellnessEntry(sleepHours: 7.5, waterGlasses: 4),
            WellnessEntry(sleepHours: 6.8, waterGlasses: 3),
        ]
    }
}

enum HealthTab: String, CaseIterable {
    case dashboard = "Dashboard"
    case calories = "Calories"
    case workouts = "Workouts"
    case wellness = "Wellness"
}
