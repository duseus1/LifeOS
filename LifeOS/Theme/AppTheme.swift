import SwiftUI

extension Color {
    static let mutedBackground = Color("MutedBackground")
    static let mutedCard = Color("MutedCard")
    static let mutedPrimaryText = Color("MutedPrimaryText")
    static let mutedSecondaryText = Color("MutedSecondaryText")

    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        let scanner = Scanner(string: hex)
        var int: UInt64 = 0
        scanner.scanHexInt64(&int)
        let r, g, b: Double
        switch hex.count {
        case 6:
            r = Double((int >> 16) & 0xFF) / 255
            g = Double((int >> 8) & 0xFF) / 255
            b = Double(int & 0xFF) / 255
        default:
            r = 0; g = 0; b = 0
        }
        self.init(red: r, green: g, blue: b)
    }
}

extension ShapeStyle where Self == Color {
    static var mutedBackground: Color { .mutedBackground }
    static var mutedCard: Color { .mutedCard }
    static var mutedPrimaryText: Color { .mutedPrimaryText }
    static var mutedSecondaryText: Color { .mutedSecondaryText }
}
