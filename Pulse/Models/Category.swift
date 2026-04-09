//
//  Category.swift
//  Pulse
//
//  Created by Abhinav Kumar on 08/04/26.
//


import SwiftUI

struct Category: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
}

let defaultCategories: [Category] = [
    Category(name: "Dining", icon: "fork.knife", color: .cyan),
    Category(name: "Shopping", icon: "bag", color: .purple),
    Category(name: "Travel", icon: "car", color: .blue),
    Category(name: "Utilities", icon: "bolt", color: .pink)
]