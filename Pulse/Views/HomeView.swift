import SwiftUI

struct HomeView: View {

    @EnvironmentObject var vm: TransactionViewModel
    @State private var showAdd = false

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {

                    headerView
                    balanceCard
                    incomeExpenseCards
                    weeklyGraph
                    recentTransactions
                }
                .padding()
            }
        }
        .sheet(isPresented: $showAdd) {
            AddTransactionView()
                .environmentObject(vm)
        }
    }
}


extension HomeView {

    var headerView: some View {
        HStack {

            HStack {
                AsyncImage(url: URL(string: "https://i.pravatar.cc/150?img=5")) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 42, height: 42)
                .clipShape(Circle())
                
                Text("Pulse")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }

            Spacer()

            HStack(spacing: 16) {

                Button {
                    showAdd = true
                } label: {
                    Image(systemName: "plus")
                        .foregroundColor(.white)
                        .padding(10)
                        .background(Color.white.opacity(0.1))
                        .clipShape(Circle())
                }

                Image(systemName: "bell.fill")
                    .foregroundColor(.purple)
            }
        }
    }
}


extension HomeView {
    
    var balanceCard: some View {
        ZStack {
            
            RoundedRectangle(cornerRadius: 28)
                .fill(
                    LinearGradient(
                        colors: [Color.purple, Color.blue],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            VStack(alignment: .leading, spacing: 16) {
                
                // TOP ROW
                HStack {
                    Text("TOTAL BALANCE")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                    
                    Spacer()
                    
                    Image(systemName: "wallet.pass")
                        .padding(8)
                        .background(Color.white.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                
                // BALANCE
                Text("$\(vm.balance, specifier: "%.2f")")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .animation(.easeInOut, value: vm.balance)
                
                // AVATAR + TEXT ROW
                HStack {
                    
                    // 👇 Avatar Stack
                    HStack(spacing: -12) {
                        
                        Image("user1")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 34, height: 34)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                        
                        Image("user2")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 34, height: 34)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                        
                        ZStack {
                            Circle()
                                .fill(Color.black.opacity(0.6))
                                .frame(width: 34, height: 34)
                            
                            Text("+4")
                                .foregroundColor(.white)
                                .font(.caption)
                                .bold()
                        }
                        .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    }
                    
                    // 👇 Text (IMPORTANT FIX)
                    Text("Shared with 6 contributors")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.leading, 8)
                    
                    Spacer()
                }
            }
            .padding()
        }
        .frame(height: 170)
        .shadow(color: .purple.opacity(0.4), radius: 20, y: 10) // 🔥 premium glow
    }
    
}
extension HomeView {

    var incomeExpenseCards: some View {
        HStack(spacing: 16) {

            card(
                title: "Income",
                amount: vm.totalIncome,
                color: .green,
                icon: "arrow.down",
                change: "+12% THIS MONTH"
            )

            card(
                title: "Expenses",
                amount: vm.totalExpense,
                color: .red,
                icon: "arrow.up",
                change: "-4% THIS MONTH"
            )
        }
    }

    func card(title: String, amount: Double, color: Color, icon: String, change: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {

            Image(systemName: icon)
                .foregroundColor(color)

            Text(title)
                .foregroundColor(.gray)

            Text("$\(amount, specifier: "%.2f")")
                .foregroundColor(.white)
                .font(.headline)

            Text(change)
                .font(.caption)
                .foregroundColor(color)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(AppColors.card)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.3), radius: 10, y: 5)
    }
}


extension HomeView {

    var weeklyGraph: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("Weekly Pulse")
                    .foregroundColor(.white)
                    .font(.headline)

                Spacer()

                Text("View Analysis")
                    .foregroundColor(.purple)
                    .font(.caption)
            }

            HStack(alignment: .bottom, spacing: 10) {
                ForEach([40, 70, 120, 60, 30, 80, 50], id: \.self) { height in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            height == 120
                            ? AnyShapeStyle(AppColors.gradient)
                            : AnyShapeStyle(Color.gray.opacity(0.2))
                        )
                        .frame(width: 20, height: CGFloat(height))
                }
            }
        }
        .padding()
        .background(AppColors.card)
        .cornerRadius(20)
    }
}


extension HomeView {

    var recentTransactions: some View {
        VStack(alignment: .leading, spacing: 16) {

            HStack {
                Text("Recent Activity")
                    .foregroundColor(.white)
                    .font(.headline)

                Spacer()

                Text("See all")
                    .foregroundColor(.purple)
            }

            ForEach(vm.transactions.prefix(5)) { txn in
                transactionRow(txn)
            }
        }
    }

    func transactionRow(_ transaction: Transaction) -> some View {
        HStack {

            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 45, height: 45)

            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.category)
                    .foregroundColor(.white)

                Text(transaction.note)
                    .foregroundColor(.gray)
                    .font(.caption)
            }

            Spacer()

            Text(
                "\(transaction.type == .expense ? "-" : "+")$\(transaction.amount, specifier: "%.2f")"
            )
            .foregroundColor(transaction.type == .expense ? .red : .green)
        }
        .padding()
        .background(AppColors.card)
        .cornerRadius(20)
    }
}
