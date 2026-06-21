import Foundation

struct WellnessEntry: Identifiable {
    let id: UUID
    var date: Date
    var sleepHours: Double
    var waterGlasses: Int

    init(sleepHours: Double = 0, waterGlasses: Int = 0, date: Date = .now) {
        self.id = UUID()
        self.date = date
        self.sleepHours = sleepHours
        self.waterGlasses = waterGlasses
    }
}
