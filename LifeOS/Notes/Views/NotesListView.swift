import SwiftUI

struct NotesListView: View {
    @StateObject private var vm = NotesVM()

    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.filteredNotes) { note in
                    NavigationLink(destination: NoteEditorView(vm: vm, note: note)) {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                if note.isFavorite {
                                    Image(systemName: "star.fill")
                                        .font(.caption2)
                                        .foregroundStyle(.yellow)
                                }
                                Text(note.title)
                                    .font(.subheadline).fontWeight(.semibold)
                                    .lineLimit(1)
                            }
                            Text(note.content)
                                .font(.caption)
                                .foregroundStyle(.mutedSecondaryText)
                                .lineLimit(2)
                            Text(note.date, style: .date)
                                .font(.caption2)
                                .foregroundStyle(.mutedSecondaryText)
                        }
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            vm.deleteNote(note)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                        Button {
                            vm.toggleFavorite(note)
                        } label: {
                            Label("Favorite", systemImage: note.isFavorite ? "star.slash" : "star")
                        }
                        .tint(.yellow)
                    }
                }
            }
            .searchable(text: $vm.searchText, placement: .navigationBarDrawer, prompt: "Search notes")
            .background(Color.mutedBackground)
            .scrollContentBackground(.hidden)
            .navigationTitle("Notes")
            .toolbar {
                NavigationLink(destination: NoteEditorView(vm: vm)) {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

#Preview {
    NotesListView()
        .environmentObject(ThemeManager())
}
