import Foundation
import SwiftUI
import Combine
class TransactionViewModel: ObservableObject {

    static let sampleTransactions: [Transaction] = [
        Transaction(amount: 1200.0, type: .income, category: "Salary", date: Date(), note: "Monthly paycheck"),
        Transaction(amount: 45.5, type: .expense, category: "Groceries", date: Date().addingTimeInterval(-86400), note: "Weekly shop"),
        Transaction(amount: 12.99, type: .expense, category: "Entertainment", date: Date().addingTimeInterval(-2*86400), note: "Streaming subscription")
    ]

    @Published var transactions: [Transaction] = []

    private let storage = StorageManager()

    init() {
        print(Self.sampleTransactions.count) 
        loadTransactions()
    }

    func loadTransactions() {
        transactions = storage.load()

        if transactions.isEmpty {
            transactions = Self.sampleTransactions
           
            storage.save(transactions)
        }
    }

    func addTransaction(amount: Double,
                        type: TransactionType,
                        category: String,
                        date: Date,
                        note: String) {

        let newTransaction = Transaction(
            amount: amount,
            type: type,
            category: category,
            date: date,
            note: note
        )

        transactions.insert(newTransaction, at: 0)
        storage.save(transactions)
    }

    func deleteTransaction(at offsets: IndexSet) {
        transactions.remove(atOffsets: offsets)
        storage.save(transactions)
    }

    var totalIncome: Double {
        transactions
            .filter { $0.type == .income }
            .reduce(0) { $0 + $1.amount }
    }

    var totalExpense: Double {
        transactions
            .filter { $0.type == .expense }
            .reduce(0) { $0 + $1.amount }
    }

    var balance: Double {
        totalIncome - totalExpense
    }
}
