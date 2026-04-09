import SwiftUI

struct MainTabView: View {

    @EnvironmentObject var vm: TransactionViewModel   
    @EnvironmentObject var appState: AppState

    @State private var selectedTab = 0
    @State private var showAdd = false

    var body: some View {
        ZStack {

            AppColors.background.ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: - Screens
                ZStack {
                    switch selectedTab {

                    case 0:
                        NavigationStack {
                            HomeView()
                        }

                    case 1:
                        NavigationStack {
                            InsightsView()
                        }

                    case 2:
                        NavigationStack {
                            ProfileView()
                        }

                    default:
                        HomeView()
                    }
                }
                .environmentObject(vm)
                .environmentObject(appState)

                customTabBar
            }
        }
        .sheet(isPresented: $showAdd) {
            AddTransactionView()
                .environmentObject(vm)
        }
    }
}
extension MainTabView {

    var customTabBar: some View {
        HStack {

            Spacer()

            tabButton(icon: "house.fill", index: 0)

            Spacer()

            // ➕ Floating Button
            Button {
                showAdd = true
            } label: {
                ZStack {
                    Circle()
                        .fill(AppColors.gradient)
                        .frame(width: 65, height: 65)
                        .shadow(color: .purple.opacity(0.5), radius: 12, y: 6)

                    Image(systemName: "plus")
                        .foregroundColor(.white)
                        .font(.title2)
                }
            }
            .offset(y: -25)

            Spacer()

            tabButton(icon: "chart.bar.fill", index: 1)

            Spacer()

            tabButton(icon: "person.fill", index: 2) // 👤 PROFILE

            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 10)
        .padding(.bottom, 20)
        .background(
            AppColors.card
                .shadow(color: .black.opacity(0.4), radius: 20, y: -5)
        )
    }

    func tabButton(icon: String, index: Int) -> some View {
        Button {
            withAnimation(.easeInOut) {
                selectedTab = index
            }
        } label: {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(selectedTab == index ? .white : .gray)
        }
    }
}
