import Foundation

class AICoachVM: ObservableObject {
    @Published var messages: [ChatMessage]
    @Published var inputText: String = ""
    @Published var isThinking: Bool = false

    private let systemPrompt = """
    You are a health and wellness coach integrated into LifeOS, a personal health app. \
    You have access to the user's health data and notes. Be supportive, evidence-based, and concise.
    """

    init() {
        self.messages = [
            ChatMessage(role: .assistant, content: "Hi, I'm your AI Health Coach. How can I help you today?")
        ]
    }

    func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        let userMessage = ChatMessage(role: .user, content: text)
        messages.append(userMessage)
        inputText = ""
        isThinking = true
        // OpenAI integration will be added in a later phase
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak self] in
            guard let self else { return }
            self.isThinking = false
            self.messages.append(ChatMessage(role: .assistant, content: "I'm currently in setup mode. I'll be fully powered by OpenAI once we connect the API key in Settings."))
        }
    }
}
