import Foundation

class NotesVM: ObservableObject {
    @Published var notes: [Note]
    @Published var searchText: String = ""

    var filteredNotes: [Note] {
        if searchText.isEmpty {
            return notes
        }
        return notes.filter { $0.title.localizedCaseInsensitiveContains(searchText) || $0.content.localizedCaseInsensitiveContains(searchText) }
    }

    init() {
        self.notes = []
        loadMockData()
    }

    func addNote(_ note: Note) {
        notes.insert(note, at: 0)
    }

    func updateNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index] = note
        }
    }

    func deleteNote(_ note: Note) {
        notes.removeAll { $0.id == note.id }
    }

    func toggleFavorite(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].isFavorite.toggle()
        }
    }

    private func loadMockData() {
        notes = [
            Note(title: "Morning Routine", content: "Wake up at 6am, stretch for 10 min, drink 2 glasses of water.", isFavorite: true),
            Note(title: "Meal Prep Ideas", content: "Monday: Grilled chicken with quinoa and broccoli."),
            Note(title: "Weekly Goals", content: "Run 3 times, meditate daily, sleep by 10pm.", isFavorite: true),
        ]
    }
}
