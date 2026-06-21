import Foundation

struct WorkoutEntry: Identifiable {
    let id: UUID
    var date: Date
    var type: WorkoutType
    var durationMinutes: Int
    var caloriesBurned: Double

    init(type: WorkoutType = .running, durationMinutes: Int = 0, caloriesBurned: Double = 0, date: Date = .now) {
        self.id = UUID()
        self.date = date
        self.type = type
        self.durationMinutes = durationMinutes
        self.caloriesBurned = caloriesBurned
    }
}

enum WorkoutType: String, CaseIterable, Codable {
    case running = "Running"
    case walking = "Walking"
    case cycling = "Cycling"
    case swimming = "Swimming"
    case strength = "Strength"
    case yoga = "Yoga"
    case hiit = "HIIT"
    case other = "Other"
}
