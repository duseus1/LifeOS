import SwiftUI

struct ChatBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.role == .user {
                Spacer(minLength: 60)
            }

            Text(message.content)
                .font(.subheadline)
                .foregroundStyle(message.role == .user ? .white : .mutedPrimaryText)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(
                    message.role == .user
                        ? Color.accentColor
                        : Color.mutedCard,
                    in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                )

            if message.role == .assistant {
                Spacer(minLength: 60)
            }
        }
    }
}

#Preview {
    VStack {
        ChatBubble(message: ChatMessage(role: .assistant, content: "Hello! How can I help you today?"))
        ChatBubble(message: ChatMessage(role: .user, content: "I need help with my fitness plan."))
    }
    .padding()
    .environmentObject(ThemeManager())
}
