
import Foundation
import FirebaseAuth

@MainActor
final class AuthViewModel: ObservableObject {
    
    @Published private(set) var currentUser: User?
    @Published private(set) var isAuthenticated: Bool = false
    
    init() {
        currentUser = Auth.auth().currentUser
        isAuthenticated = currentUser != nil
    }
    
    func signUp(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            guard let self else { return }
            
            if let error {
                print("Sign Up Error:", error.localizedDescription)
                return
            }
            
            self.currentUser = result?.user
            self.isAuthenticated = true
        }
    }
    
    func signIn(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            guard let self else { return }
            
            if let error {
                print("Sign In Error:", error.localizedDescription)
                return
            }
            
            self.currentUser = result?.user
            self.isAuthenticated = true
        }
    }
    
    func signOut() {
        do {
            try Auth.auth().signOut()
            currentUser = nil
            isAuthenticated = false
        } catch {
            print("Sign Out Error:", error.localizedDescription)
        }
    }
}
