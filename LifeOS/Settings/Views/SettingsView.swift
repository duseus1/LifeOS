import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var themeManager: ThemeManager

    var body: some View {
        NavigationStack {
            Form {
                Section("Appearance") {
                    HStack {
                        Label("Dark Mode", systemImage: themeManager.isDarkMode ? "moon.fill" : "sun.max.fill")
                        Spacer()
                        Toggle("", isOn: Binding(
                            get: { themeManager.colorScheme == .dark },
                            set: { _ in themeManager.toggleColorScheme() }
                        ))
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Label("Accent Color", systemImage: "paintpalette.fill")
                        AccentColorPicker()
                            .padding(.leading, 4)
                    }
                }

                Section("Integration") {
                    Label("OpenAI API Key", systemImage: "key.fill")
                        .foregroundStyle(.mutedSecondaryText)
                    Text("Will be configured in a later update")
                        .font(.caption)
                        .foregroundStyle(.mutedSecondaryText)
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.mutedSecondaryText)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(ThemeManager())
}
