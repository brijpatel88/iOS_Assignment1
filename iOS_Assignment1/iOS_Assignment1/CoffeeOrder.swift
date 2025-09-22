//
//  CoffeeOrder.swift
//  iOS_Assignment1
//
//  Created by Brijesh Patel on 2025-09-22.
//

import Foundation

// Model representing a coffee order

struct CoffeeOrder: Codable, Identifiable {
    var id: UUID = UUID()
    var drinkType: String
    var size: String
    var milk: Bool
    var sugar: Bool
}

// Model representing a team member

struct TeamMember: Codable, Identifiable {
    var id: UUID = UUID()
    var name: String
    var favoriteOrder: CoffeeOrder
}
