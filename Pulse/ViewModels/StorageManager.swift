//
//  StorageManager.swift
//  Pulse
//
//  Created by Abhinav Kumar on 08/04/26.
//


import Foundation

class StorageManager {
    private let key = "transactions"

    func save(_ transactions: [Transaction]) {
        if let data = try? JSONEncoder().encode(transactions) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func load() -> [Transaction] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let transactions = try? JSONDecoder().decode([Transaction].self, from: data)
        else {
            return []
        }
        return transactions
    }
}