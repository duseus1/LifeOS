import SwiftUI

struct HealthDashboardView: View {
    @StateObject private var vm = HealthDashboardVM()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    summaryCard(
                        icon: "flame.fill",
                        title: "Calories",
                        value: "\(Int(vm.todayCaloriesConsumed)) / \(Int(vm.todayCaloriesBurned)) kcal",
                        subtitle: "Consumed / Burned",
                        color: .orange
                    )
                    .onTapGesture {
                        vm.selectedTab = .calories
                    }

                    summaryCard(
                        icon: "figure.run",
                        title: "Workouts",
                        value: "\(vm.todayWorkoutMinutes) min",
                        subtitle: "Today's activity",
                        color: .green
                    )
                    .onTapGesture {
                        vm.selectedTab = .workouts
                    }

                    summaryCard(
                        icon: "moon.fill",
                        title: "Sleep",
                        value: "\(vm.todaySleepHours, specifier: "%.1f") h",
                        subtitle: "Last night",
                        color: .purple
                    )
                    .onTapGesture {
                        vm.selectedTab = .wellness
                    }

                    summaryCard(
                        icon: "drop.fill",
                        title: "Water",
                        value: "\(vm.todayWaterGlasses) glasses",
                        subtitle: "Today",
                        color: .blue
                    )
                    .onTapGesture {
                        vm.selectedTab = .wellness
                    }
                }
                .padding()
            }
            .background(Color.mutedBackground)
            .navigationTitle("LifeOS")
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }

    private func summaryCard(icon: String, title: String, value: String, subtitle: String, color: Color) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
                .frame(width: 40, height: 40)
                .background(color.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .foregroundStyle(.mutedSecondaryText)
                Text(value)
                    .font(.title3).fontWeight(.semibold)
                    .foregroundStyle(.mutedPrimaryText)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.mutedSecondaryText)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.mutedSecondaryText)
        }
        .padding()
        .background(Color.mutedCard, in: RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    HealthDashboardView()
        .environmentObject(ThemeManager())
}
