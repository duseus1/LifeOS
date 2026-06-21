import SwiftUI

class ThemeManager: ObservableObject {
    @Published var colorScheme: ColorScheme? {
        didSet { persist() }
    }
    @Published var accentColor: AccentColor = .deepBlue {
        didSet { persist() }
    }

    var isDarkMode: Bool {
        colorScheme == .dark
    }

    init() {
        load()
    }

    func toggleColorScheme() {
        withAnimation(.easeInOut(duration: 0.2)) {
            if colorScheme == nil {
                colorScheme = .dark
            } else if colorScheme == .dark {
                colorScheme = .light
            } else {
                colorScheme = nil
            }
        }
    }

    private func persist() {
        UserDefaults.standard.set(colorScheme == .dark ? "dark" : colorScheme == .light ? "light" : "system", forKey: "colorScheme")
        if let data = try? JSONEncoder().encode(accentColor) {
            UserDefaults.standard.set(data, forKey: "accentColor")
        }
    }

    private func load() {
        let saved = UserDefaults.standard.string(forKey: "colorScheme") ?? "system"
        switch saved {
        case "dark": colorScheme = .dark
        case "light": colorScheme = .light
        default: colorScheme = nil
        }
        if let data = UserDefaults.standard.data(forKey: "accentColor"),
           let color = try? JSONDecoder().decode(AccentColor.self, from: data) {
            accentColor = color
        }
    }
}
