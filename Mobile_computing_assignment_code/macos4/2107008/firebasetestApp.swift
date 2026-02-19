
//
//  firebasetestApp.swift
//  firebasetest
//
//  Created by macos on 1/2/26.
//
import SwiftUI
import Firebase

@main
struct FirebasetestApp: App {
    
    @StateObject private var authViewModel = AuthViewModel()
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authViewModel)
        }
    }
}

struct RootView: View {
    
    @EnvironmentObject var authViewModel: AuthViewModel
    
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                ContentView()
            } else {
                loginView
            }
        }
        .padding()
    }
    
    private var loginView: some View {
        VStack(spacing: 16) {
            
            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
            
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
            
            HStack {
                Button("Sign In") {
                    authViewModel.signIn(email: email, password: password)
                }
                
                Button("Sign Up") {
                    authViewModel.signUp(email: email, password: password)
                }
            }
        }
    }
}
