import Foundation

struct ChatMessage: Identifiable {
    let id: UUID
    var role: MessageRole
    var content: String
    var timestamp: Date

    init(role: MessageRole, content: String, timestamp: Date = .now) {
        self.id = UUID()
        self.role = role
        self.content = content
        self.timestamp = timestamp
    }
}

enum MessageRole: Codable {
    case user
    case assistant
    case system
}
