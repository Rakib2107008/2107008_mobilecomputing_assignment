import SwiftUI
struct AuthView: View {
    
    @EnvironmentObject private var authViewModel: AuthViewModel
    
    @State private var email: String = ""
    @State private var password: String = ""
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Welcome")
                .font(.largeTitle)
                .bold()
            
            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
            
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
            
            Button("Sign In") {
                authViewModel.signIn(email: email, password: password)
            }
            .buttonStyle(.borderedProminent)
            
            Button("Sign Up") {
                authViewModel.signUp(email: email, password: password)
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

