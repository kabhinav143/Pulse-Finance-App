import SwiftUI

struct InsightsView: View {

    @EnvironmentObject var vm: TransactionViewModel

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {

                    header
                    balanceCard
                    monthlyTrends
                    spendingBreakdown
                    smartGoal
                    aiTip
                }
                .padding()
            }
        }
    }
}
extension InsightsView {

    var header: some View {
        HStack {

            HStack {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 40, height: 40)

                Text("Pulse")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }

            Spacer()

            Image(systemName: "bell.fill")
                .foregroundColor(.purple)
        }
    }
}
extension InsightsView {

    var balanceCard: some View {
        VStack(alignment: .leading, spacing: 16) {

            Text("TOTAL BALANCE")
                .foregroundColor(.gray)
                .font(.caption)

            Text("$\(vm.balance, specifier: "%.2f")")
                .foregroundColor(.white)
                .font(.system(size: 34, weight: .bold))

            HStack(spacing: 40) {

                VStack(alignment: .leading) {
                    Text("INCOME")
                        .foregroundColor(.gray)
                        .font(.caption)

                    Text("+$\(vm.totalIncome, specifier: "%.0f")")
                        .foregroundColor(.green)
                }

                VStack(alignment: .leading) {
                    Text("EXPENSES")
                        .foregroundColor(.gray)
                        .font(.caption)

                    Text("-$\(vm.totalExpense, specifier: "%.0f")")
                        .foregroundColor(.red)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColors.card)
        .cornerRadius(24)
    }
}
extension InsightsView {

    var monthlyTrends: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("Monthly Trends")
                    .foregroundColor(.white)
                    .font(.headline)

                Spacer()

                Text("Last 6 Months")
                    .foregroundColor(.gray)
                    .font(.caption)
            }

            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(AppColors.card)
                    .frame(height: 180)

                Text("Graph Coming Soon")
                    .foregroundColor(.gray)
            }

            HStack {
                ForEach(["JAN","FEB","MAR","APR","MAY","JUN"], id: \.self) { month in
                    Spacer()
                    Text(month)
                        .font(.caption2)
                        .foregroundColor(month == "JUN" ? .purple : .gray)
                    Spacer()
                }
            }
        }
    }
}
extension InsightsView {
    
    var spendingBreakdown: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text("Spending Breakdown")
                .foregroundColor(.white)
                .font(.headline)
            
            breakdownRow(title: "Lifestyle & Retail", value: 0.42, color: .purple, icon: "bag")
            breakdownRow(title: "Food & Dining", value: 0.28, color: .blue, icon: "fork.knife")
            breakdownRow(title: "Transport", value: 0.15, color: .cyan, icon: "car")
            breakdownRow(title: "Utilities", value: 0.15, color: .pink, icon: "bolt")
        }
        .padding()
        .background(AppColors.card)
        .cornerRadius(20)
    }
    
    func breakdownRow(title: String, value: Double, color: Color, icon: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                
                Text(title)
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("\(Int(value * 100))%")
                    .foregroundColor(.gray)
            }
            
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white.opacity(0.08))
                    
                    RoundedRectangle(cornerRadius: 10)
                        .fill(color)
                        .frame(width: geo.size.width * value)
                        .animation(.easeInOut(duration: 0.5), value: value)
                }
                .frame(height: 6)
            }
        }
    }
}
extension InsightsView {
        
        var smartGoal: some View {
            VStack(alignment: .leading, spacing: 12) {
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("Smart Goal")
                            .foregroundColor(.white)
                        
                        Text("New York Vacation Fund")
                            .foregroundColor(.gray)
                            .font(.caption)
                    }
                    
                    Spacer()
                    
                    Circle()
                        .fill(Color.blue.opacity(0.2))
                        .frame(width: 40, height: 40)
                }
                
                Text("$4,200 / $6,000")
                    .foregroundColor(.white)
                    .font(.headline)
                
                ZStack(alignment: .leading) {
                    
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white.opacity(0.08))
                    
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.cyan)
                        .frame(width: 200) // approx 70%
                }
                .frame(height: 6)
                
                Text("70% Reached")
                    .foregroundColor(.cyan)
                    .font(.caption)
            }
            .padding()
            .background(AppColors.card)
            .cornerRadius(20)
        }
    }
    extension InsightsView {
        
        var aiTip: some View {
            VStack(spacing: 14) {
                
                Circle()
                    .fill(AppColors.gradient)
                    .frame(width: 50, height: 50)
                
                Text("Pulse AI Tip")
                    .foregroundColor(.white)
                    .font(.headline)
                
                Text("Swap dining out for home cooking this week to save $120.")
                    .foregroundColor(.gray)
                    .font(.caption)
                    .multilineTextAlignment(.center)
                
                Text("APPLY STRATEGY")
                    .foregroundColor(.purple)
                    .font(.caption)
            }
            .padding()
            .background(
                LinearGradient(
                    colors: [Color.purple.opacity(0.2), Color.blue.opacity(0.2)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(20)
        }
    }

