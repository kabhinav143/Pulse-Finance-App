//
//  ProfileView.swift
//  Pulse
//
//  Created by Abhinav Kumar on 09/04/26.
//


import SwiftUI

struct ProfileView: View {

    @EnvironmentObject var appState: AppState

    @State private var name = ""
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            VStack(spacing: 20) {

                // HEADER
                HStack {
                    Text("Profile")
                        .font(.title2)
                        .foregroundColor(.white)

                    Spacer()

                    Button("Logout") {
                        appState.logout()
                    }
                    .foregroundColor(.red)
                }
                .padding()

               
                VStack(spacing: 16) {

                    TextField("Full Name", text: $name)
                        .padding()
                        .background(AppColors.card)
                        .cornerRadius(12)
                        .foregroundColor(.white)

                    TextField("Email", text: $email)
                        .padding()
                        .background(AppColors.card)
                        .cornerRadius(12)
                        .foregroundColor(.white)
                        .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                            )

                    SecureField("Password", text: $password)
                        .padding()
                        .background(AppColors.card)
                        .cornerRadius(12)
                        .foregroundColor(.white)

                    Button("Update Details") {
                        let user = User(name: name, email: email, password: password)
                        appState.login(user: user)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(AppColors.gradient)
                    .cornerRadius(12)
                    .foregroundColor(.white)
                }
                .padding()

                Spacer()
            }
        }
        .onAppear {
            if let user = appState.currentUser {
                name = user.name
                email = user.email
                password = user.password
            }
        }
    }
}
