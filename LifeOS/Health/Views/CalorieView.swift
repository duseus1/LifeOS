import SwiftUI

struct CalorieView: View {
    @ObservedObject var vm: HealthDashboardVM
    @State private var foodItem: String = ""
    @State private var calories: String = ""

    var body: some View {
        List {
            Section("Today's Summary") {
                HStack {
                    Label("Consumed", systemImage: "fork.knife")
                    Spacer()
                    Text("\(Int(vm.todayCaloriesConsumed)) kcal")
                        .foregroundStyle(.mutedSecondaryText)
                }
                HStack {
                    Label("Burned", systemImage: "flame")
                    Spacer()
                    Text("\(Int(vm.todayCaloriesBurned)) kcal")
                        .foregroundStyle(.mutedSecondaryText)
                }
                HStack {
                    Label("Net", systemImage: "equal")
                    Spacer()
                    Text("\(Int(vm.todayCaloriesConsumed - vm.todayCaloriesBurned)) kcal")
                        .foregroundStyle(.mutedPrimaryText)
                        .fontWeight(.semibold)
                }
            }

            Section("Add Entry") {
                TextField("Food item", text: $foodItem)
                TextField("Calories", text: $calories)
                    .keyboardType(.numberPad)
                Button("Add") {
                    guard let kcal = Double(calories), !foodItem.isEmpty else { return }
                    vm.addCalorieEntry(CalorieEntry(caloriesConsumed: kcal, foodItems: [foodItem]))
                    foodItem = ""
                    calories = ""
                }
                .disabled(foodItem.isEmpty || calories.isEmpty)
            }

            Section("History") {
                ForEach(vm.calorieEntries) { entry in
                    HStack {
                        Text(entry.foodItems.joined(separator: ", "))
                            .font(.subheadline)
                        Spacer()
                        Text("\(Int(entry.caloriesConsumed)) kcal")
                            .foregroundStyle(.mutedSecondaryText)
                    }
                }
            }
        }
        .navigationTitle("Calories")
    }
}
