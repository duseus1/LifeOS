import SwiftUI

struct WellnessView: View {
    @ObservedObject var vm: HealthDashboardVM

    var body: some View {
        List {
            Section("Sleep") {
                HStack {
                    Label("Tonight", systemImage: "moon.zzz.fill")
                    Spacer()
                    Text("\(vm.todaySleepHours, specifier: "%.1f") h")
                        .foregroundStyle(.mutedSecondaryText)
                }
                Button("Log Sleep") {
                    vm.addWellnessEntry(WellnessEntry(sleepHours: 8.0))
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.small)
            }

            Section("Water") {
                HStack {
                    Label("Today", systemImage: "drop.fill")
                    Spacer()
                    Text("\(vm.todayWaterGlasses) glasses")
                        .foregroundStyle(.mutedSecondaryText)
                }
                HStack(spacing: 12) {
                    ForEach(1...8, id: \.self) { glass in
                        Circle()
                            .fill(glass <= vm.todayWaterGlasses ? Color.accentColor : Color.mutedSecondaryText.opacity(0.2))
                            .frame(width: 28, height: 28)
                            .onTapGesture {
                                let entry = WellnessEntry(waterGlasses: glass)
                                vm.addWellnessEntry(entry)
                            }
                    }
                }
            }

            Section("History") {
                ForEach(vm.wellnessEntries) { entry in
                    HStack {
                        Text(entry.date, style: .date)
                            .font(.subheadline)
                        Spacer()
                        Text("\(entry.sleepHours, specifier: "%.1f")h sleep")
                            .foregroundStyle(.mutedSecondaryText)
                        Text("\(entry.waterGlasses)💧")
                            .foregroundStyle(.mutedSecondaryText)
                    }
                }
            }
        }
        .navigationTitle("Wellness")
    }
}
