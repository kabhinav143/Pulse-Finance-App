//
//  DummyData.swift
//  Pulse
//
//  Created by Abhinav Kumar on 08/04/26.
//


import Foundation

let sampleTransactions: [Transaction] = [
    Transaction(amount: 5500, type: .income, category: "Salary", date: Date(), note: "Monthly Salary"),
    Transaction(amount: 42.8, type: .expense, category: "Dining", date: Date(), note: "Dinner"),
    Transaction(amount: 1299, type: .expense, category: "Shopping", date: Date(), note: "Electronics"),
    Transaction(amount: 18.5, type: .expense, category: "Travel", date: Date(), note: "Uber")
]