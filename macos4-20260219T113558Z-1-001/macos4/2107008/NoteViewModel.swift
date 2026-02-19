
//
//  NoteViewModel.swift
//  firebasetest
//
//  Created by macos on 1/2/26.
//


import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

struct Note: Identifiable, Codable {
    
    @DocumentID var id: String?
    
    let title: String
    let content: String
    let userID: String
}

@MainActor
final class FirestoreManager: ObservableObject {
    
    private let database = Firestore.firestore()
    
    @Published private(set) var notes: [Note] = []
    
    // MARK: - Create
    
    func addNote(title: String, content: String, userID: String) {
        let note = Note(title: title, content: content, userID: userID)
        
        do {
            _ = try database.collection("notes").addDocument(from: note)
        } catch {
            print("Error adding note:", error.localizedDescription)
        }
    }
    
    // MARK: - Read
    
    func fetchNotes(for userID: String) {
        database.collection("notes")
            .whereField("userID", isEqualTo: userID)
            .order(by: "title")
            .addSnapshotListener { [weak self] snapshot, error in
                guard let self else { return }
                
                if let error {
                    print("Error fetching notes:", error.localizedDescription)
                    return
                }
                
                self.notes = snapshot?.documents.compactMap {
                    try? $0.data(as: Note.self)
                } ?? []
            }
    }
    
    // MARK: - Update
    
    func update(note: Note) {
        guard let id = note.id else { return }
        
        do {
            try database.collection("notes").document(id).setData(from: note)
        } catch {
            print("Error updating note:", error.localizedDescription)
        }
    }
    
    // MARK: - Delete
    
    func delete(note: Note) {
        guard let id = note.id else { return }
        
        database.collection("notes").document(id).delete { error in
            if let error {
                print("Error deleting note:", error.localizedDescription)
            }
        }
    }
}
