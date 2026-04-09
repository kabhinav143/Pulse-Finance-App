//
//  PulseApp.swift
//  Pulse
//
//  Created by Abhinav Kumar on 08/04/26.
//

import SwiftUI
import CoreData


@main
struct PulseApp: App {

    @StateObject var appState = AppState()
    @StateObject var vm = TransactionViewModel()

    var body: some Scene {
        WindowGroup {

            if appState.isLoggedIn {
               MainTabView()
                    .environmentObject(vm)
                    .environmentObject(appState)
            } else {
                AuthView()
                    .environmentObject(appState)
            }
        }
    }
}
