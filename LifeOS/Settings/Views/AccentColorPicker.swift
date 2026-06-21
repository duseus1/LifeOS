import SwiftUI

struct AccentColorPicker: View {
    @EnvironmentObject private var themeManager: ThemeManager

    var body: some View {
        HStack(spacing: 16) {
            ForEach(AccentColor.allCases, id: \.self) { color in
                Circle()
                    .fill(color.color)
                    .frame(width: 36, height: 36)
                    .overlay(
                        Circle()
                            .stroke(themeManager.accentColor == color ? Color.mutedPrimaryText : Color.clear, lineWidth: 2)
                    )
                    .onTapGesture {
                        themeManager.accentColor = color
                    }
            }
        }
    }
}

#Preview {
    AccentColorPicker()
        .environmentObject(ThemeManager())
        .padding()
}
