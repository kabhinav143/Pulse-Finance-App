import SwiftUI

struct AuthView: View {

    @EnvironmentObject var appState: AppState

    @State private var isSignIn = true
    @State private var email = ""
    @State private var password = ""
    @State private var name = ""

    @State private var showError = false
    @State private var errorMessage = ""

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            VStack(spacing: 30) {

                Spacer()

              
                VStack(spacing: 12) {
                    Text("P")
                        .font(.largeTitle)
                        .frame(width: 70, height: 70)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(18)

                    Text("Welcome to Pulse")
                        .font(.title2)
                        .foregroundColor(.white)

                    Text("Track your finances with ease")
                        .foregroundColor(.gray)
                        .font(.caption)
                }

                
                VStack(spacing: 18) {

                    Text("Get started")
                        .foregroundColor(.white)
                        .font(.headline)

                    Text("Sign in to your account or create a new one")
                        .foregroundColor(.gray)
                        .font(.caption)

                    
                    HStack {
                        toggleButton(title: "Sign In", selected: isSignIn) {
                            isSignIn = true
                        }

                        toggleButton(title: "Sign Up", selected: !isSignIn) {
                            isSignIn = false
                        }
                    }
                    .padding(4)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(14)

             
                    if !isSignIn {
                        inputField("Full Name", text: $name)
                    }

                    inputField("Email", text: $email)

                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(12)
                        .foregroundColor(.white)

                 
                    if showError {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }

               
                    Button {

                        // VALIDATION
                        guard !email.isEmpty, !password.isEmpty else {
                            errorMessage = "Please fill all fields"
                            showError = true
                            return
                        }

                        if !isSignIn && name.isEmpty {
                            errorMessage = "Enter full name"
                            showError = true
                            return
                        }

                        // SUCCESS → LOGIN / SIGNUP
                        let user = User(
                            name: isSignIn ? (name.isEmpty ? "User" : name) : name,
                            email: email,
                            password: password
                        )

                        appState.login(user: user)

                    } label: {
                        Text(isSignIn ? "Sign In" : "Create Account")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(AppColors.gradient)
                            .foregroundColor(.white)
                            .cornerRadius(16)
                            .shadow(color: .purple.opacity(0.4), radius: 10, y: 5)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 22)
                        .fill(AppColors.card)
                        .shadow(color: .black.opacity(0.4), radius: 20, y: 10)
                )
                .padding(.horizontal)

                Spacer()
            }
        }
    }
}

extension AuthView {

    func toggleButton(title: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .frame(maxWidth: .infinity)
                .padding()
                .background(selected ? Color.white : Color.clear)
                .foregroundColor(selected ? .black : .white)
                .cornerRadius(12)
        }
    }
}


extension AuthView {

    func inputField(_ placeholder: String, text: Binding<String>) -> some View {
        TextField(placeholder, text: text)
            .padding()
            .background(Color.white.opacity(0.05))
            .cornerRadius(12)
            .foregroundColor(.white)
    }
}
