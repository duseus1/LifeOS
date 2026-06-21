import SwiftUI

struct WorkoutListView: View {
    @ObservedObject var vm: HealthDashboardVM
    @State private var showingAdd = false

    var body: some View {
        List {
            Section("Today") {
                let today = vm.workoutEntries.filter { Calendar.current.isDateInToday($0.date) }
                if today.isEmpty {
                    Text("No workouts logged today")
                        .foregroundStyle(.mutedSecondaryText)
                } else {
                    ForEach(today) { entry in
                        row(for: entry)
                    }
                }
            }

            Section("History") {
                ForEach(vm.workoutEntries) { entry in
                    row(for: entry)
                }
            }
        }
        .navigationTitle("Workouts")
        .toolbar {
            Button("Add", systemImage: "plus") {
                showingAdd = true
            }
        }
        .sheet(isPresented: $showingAdd) {
            AddWorkoutView(vm: vm)
        }
    }

    private func row(for entry: WorkoutEntry) -> some View {
        HStack {
            Image(systemName: icon(for: entry.type))
                .foregroundStyle(Color.accentColor)
                .frame(width: 28)
            VStack(alignment: .leading) {
                Text(entry.type.rawValue)
                    .font(.subheadline).fontWeight(.medium)
                Text("\(entry.durationMinutes) min")
                    .font(.caption)
                    .foregroundStyle(.mutedSecondaryText)
            }
            Spacer()
            Text("\(Int(entry.caloriesBurned)) kcal")
                .foregroundStyle(.mutedSecondaryText)
        }
    }

    private func icon(for type: WorkoutType) -> String {
        switch type {
        case .running: return "figure.run"
        case .walking: return "figure.walk"
        case .cycling: return "figure.outdoor.cycle"
        case .swimming: return "figure.pool.swim"
        case .strength: return "figure.strengthtraining.traditional"
        case .yoga: return "figure.yoga"
        case .hiit: return "figure.highintensity.intervaltraining"
        case .other: return "figure.mixed.cardio"
        }
    }
}

struct AddWorkoutView: View {
    @ObservedObject var vm: HealthDashboardVM
    @Environment(\.dismiss) private var dismiss
    @State private var type: WorkoutType = .running
    @State private var duration: String = ""
    @State private var calories: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Picker("Type", selection: $type) {
                    ForEach(WorkoutType.allCases, id: \.self) { t in
                        Text(t.rawValue).tag(t)
                    }
                }
                TextField("Duration (min)", text: $duration)
                    .keyboardType(.numberPad)
                TextField("Calories burned", text: $calories)
                    .keyboardType(.numberPad)
            }
            .navigationTitle("Add Workout")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard let d = Int(duration), let c = Double(calories) else { return }
                        vm.addWorkoutEntry(WorkoutEntry(type: type, durationMinutes: d, caloriesBurned: c))
                        dismiss()
                    }
                    .disabled(duration.isEmpty || calories.isEmpty)
                }
            }
        }
    }
}
