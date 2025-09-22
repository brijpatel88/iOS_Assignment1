//
//  TeamMemberListView.swift
//  iOS_Assignment1
//
//  Created by Brijesh Patel on 2025-09-22.
//

import SwiftUI

struct TeamMemberListView: View {
    @State private var teamMembers: [TeamMember] = [
        TeamMember(name: "John", favoriteOrder: CoffeeOrder(drinkType: "Coffee", size: "Medium", milk: false, sugar: false)),
        TeamMember(name: "James", favoriteOrder: CoffeeOrder(drinkType: "Latte", size: "Small", milk: true, sugar: false)),
        TeamMember(name: "Sarah", favoriteOrder: CoffeeOrder(drinkType: "Coffee", size: "Medium", milk: false, sugar: false)),
        TeamMember(name: "Rockie", favoriteOrder: CoffeeOrder(drinkType: "Latte", size: "Small", milk: true, sugar: false))
    ]
    var body: some View {
        List {
            ForEach(teamMembers) { member in
                VStack(alignment: .leading) {
                    Text(member.name)
                        .font(.headline)
                    Text("Favorite: \(member.favoriteOrder.size) \(member.favoriteOrder.drinkType)")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                }
                
                }
            }
        .navigationBarTitle("Team Members")
        }
}
