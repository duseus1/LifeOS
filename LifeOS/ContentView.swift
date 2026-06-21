import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HealthDashboardView()
                .tabItem {
                    Label("Health", systemImage: "heart.fill")
                }

            AICoachView()
                .tabItem {
                    Label("AI Coach", systemImage: "sparkles")
                }

            NotesListView()
                .tabItem {
                    Label("Notes", systemImage: "note.text")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(ThemeManager())
}
