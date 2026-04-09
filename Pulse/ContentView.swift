import SwiftUI

struct ContentView: View {

    @StateObject var vm = TransactionViewModel()

    var body: some View {
        HomeView()
            .environmentObject(vm)
    }
}
