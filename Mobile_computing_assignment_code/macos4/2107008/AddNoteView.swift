
import SwiftUI
import FirebaseAuth

struct AddNoteView: View {
    
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var noteManager: FirestoreManager
    
    @State private var noteTitle: String = ""
    @State private var noteContent: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Note Details") {
                    TextField("Title", text: $noteTitle)
                    TextField("Content", text: $noteContent)
                }
                
                Button("Save", action: saveNote)
                    .disabled(noteTitle.isEmpty || noteContent.isEmpty)
            }
            .navigationTitle("Add Note")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", action: { dismiss() })
                }
            }
        }
    }
    
    private func saveNote() {
        guard let userID = Auth.auth().currentUser?.uid else {
            print("No authenticated user found.")
            return
        }
        
        noteManager.addNote(
            title: noteTitle,
            content: noteContent,
            userID: userID
        )
        
        dismiss()
    }
}

