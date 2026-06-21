import SwiftUI

@main
struct LifeOSApp: App {
    @StateObject private var themeManager = ThemeManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(themeManager)
                .preferredColorScheme(themeManager.colorScheme)
                .accentColor(themeManager.accentColor.color)
        }
    }
}
