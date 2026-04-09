import SwiftUI
import Combine
class AppState: ObservableObject {

    @Published var isLoggedIn: Bool = false
    @Published var currentUser: User?

    private let manager = UserManager()

    init() {
        loadUser()
    }

    func loadUser() {
        if let user = manager.getUser() {
            self.currentUser = user
            self.isLoggedIn = true
        }
    }

    func login(user: User) {
        manager.saveUser(user)
        self.currentUser = user
        self.isLoggedIn = true
    }

    func logout() {
        manager.logout()
        self.currentUser = nil
        self.isLoggedIn = false
    }
}
