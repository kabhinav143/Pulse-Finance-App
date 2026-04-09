//
//  UserManager.swift
//  Pulse
//
//  Created by Abhinav Kumar on 09/04/26.
//


import Foundation

class UserManager {

    private let key = "loggedInUser"

    func saveUser(_ user: User) {
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func getUser() -> User? {
        guard let data = UserDefaults.standard.data(forKey: key),
              let user = try? JSONDecoder().decode(User.self, from: data)
        else { return nil }

        return user
    }

    func logout() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}