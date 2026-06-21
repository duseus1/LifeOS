import SwiftUI

enum AccentColor: String, CaseIterable, Codable {
    case deepBlue
    case lightBlue
    case deepPurple
    case red
    case white

    var color: Color {
        switch self {
        case .deepBlue: return Color(red: 0.102, green: 0.235, blue: 0.431)
        case .lightBlue: return Color(red: 0.482, green: 0.655, blue: 0.788)
        case .deepPurple: return Color(red: 0.290, green: 0.247, blue: 0.420)
        case .red: return Color(red: 0.702, green: 0.290, blue: 0.290)
        case .white: return Color(red: 0.941, green: 0.937, blue: 0.929)
        }
    }

    var displayName: String {
        switch self {
        case .deepBlue: return "Deep Blue"
        case .lightBlue: return "Light Blue"
        case .deepPurple: return "Deep Purple"
        case .red: return "Red"
        case .white: return "White"
        }
    }
}
