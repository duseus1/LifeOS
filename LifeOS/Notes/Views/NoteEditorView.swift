import SwiftUI

struct NoteEditorView: View {
    @ObservedObject var vm: NotesVM
    @Environment(\.dismiss) private var dismiss
    @State private var title: String
    @State private var content: String
    @State private var isFavorite: Bool
    private let existingNote: Note?
    private var isNew: Bool { existingNote == nil }

    init(vm: NotesVM, note: Note? = nil) {
        self.vm = vm
        self.existingNote = note
        _title = State(initialValue: note?.title ?? "")
        _content = State(initialValue: note?.content ?? "")
        _isFavorite = State(initialValue: note?.isFavorite ?? false)
    }

    var body: some View {
        Form {
            TextField("Title", text: $title)
                .font(.headline)

            Section("Content") {
                TextEditor(text: $content)
                    .frame(minHeight: 200)
            }

            Toggle(isOn: $isFavorite) {
                Label("Favorite", systemImage: "star")
            }
        }
        .navigationTitle(isNew ? "New Note" : "Edit Note")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                    if isNew {
                        vm.addNote(Note(title: title, content: content, isFavorite: isFavorite))
                    } else if let note = existingNote {
                        var updated = note
                        updated.title = title
                        updated.content = content
                        updated.isFavorite = isFavorite
                        vm.updateNote(updated)
                    }
                    dismiss()
                }
                .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
    }
}

#Preview {
    NavigationStack {
        NoteEditorView(vm: NotesVM())
    }
    .environmentObject(ThemeManager())
}
