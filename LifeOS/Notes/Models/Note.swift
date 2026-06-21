import Foundation

struct Note: Identifiable {
    let id: UUID
    var title: String
    var content: String
    var date: Date
    var isFavorite: Bool

    init(title: String = "", content: String = "", date: Date = .now, isFavorite: Bool = false) {
        self.id = UUID()
        self.title = title
        self.content = content
        self.date = date
        self.isFavorite = isFavorite
    }
}
