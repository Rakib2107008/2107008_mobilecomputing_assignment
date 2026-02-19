//
import SwiftUI
import FirebaseAuth
struct NoteRow: View {
    
    let note: Note
    let onDelete: () -> Void
    let onEdit: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(note.title)
                .font(.headline)
            
            Text(note.content)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .swipeActions(edge: .trailing) {
            Button("Delete", role: .destructive, action: onDelete)
            Button("Edit", action: onEdit)
                .tint(.blue)
        }
    }
}

struct ContentView: View {
    
    @StateObject private var noteManager = FirestoreManager()
    @EnvironmentObject private var authViewModel: AuthViewModel
    
    @State private var isShowingAddNote = false
    @State private var selectedNote: Note?
    
    var body: some View {
        NavigationStack {
            VStack {
                notesList
                signOutButton
            }
            .navigationTitle("Notes")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        selectedNote = nil
                        isShowingAddNote = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .task {
                fetchNotes()
            }
            .sheet(isPresented: $isShowingAddNote) {
                AddNoteView(noteManager: noteManager)
            }
        }
    }
}

// MARK: - Subviews

private extension ContentView {
    
    var notesList: some View {
        List {
            ForEach(noteManager.notes) { note in
                NoteRow(
                    note: note,
                    onDelete: {
                        noteManager.delete(note: note)
                    },
                    onEdit: {
                        selectedNote = note
                        isShowingAddNote = true
                    }
                )
            }
        }
        .listStyle(.plain)
    }
    
    var signOutButton: some View {
        Button(role: .destructive) {
            authViewModel.signOut()
        } label: {
            Text("Sign Out")
                .frame(maxWidth: .infinity)
                .padding()
        }
        .buttonStyle(.borderedProminent)
        .padding()
    }
}

// MARK: - Logic

private extension ContentView {
    
    func fetchNotes() {
        guard let userID = Auth.auth().currentUser?.uid else {
            print("No authenticated user.")
            return
        }
        
        noteManager.fetchNotes(for: userID)
    }
}
