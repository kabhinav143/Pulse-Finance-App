//
//  TransactionType.swift
//  Pulse
//
//  Created by Abhinav Kumar on 08/04/26.
//


import Foundation

enum TransactionType: String, Codable {
    case income
    case expense
}

struct Transaction: Identifiable, Codable {
    let id: UUID
    var amount: Double
    var type: TransactionType
    var category: String
    var date: Date
    var note: String

    init(id: UUID = UUID(),
         amount: Double,
         type: TransactionType,
         category: String,
         date: Date,
         note: String) {
        self.id = id
        self.amount = amount
        self.type = type
        self.category = category
        self.date = date
        self.note = note
    }
}