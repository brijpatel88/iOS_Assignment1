//
//  CoffeeOrderView.swift
//  iOS_Assignment1
//
//  Created by Brijesh Patel on 2025-09-22.
//

import SwiftUI

// screen to create or edit a coffee order
struct CoffeeOrderView: View {
    
    @State private var order = CoffeeOrder(drinkType: "", size: "Medium", milk: false, sugar: false)
    
    var body: some View {
        Form {
            Section(header: Text("Drink")) {
                TextField("Type (e.g., Coffee, Latte, Tea)", text: $order.drinkType)
                
                Picker("size", selection: $order.size) {
                    Text("Small").tag("Small")
                    Text("Medium").tag("Medium")
                    Text("Large").tag("Large")
                }
                .pickerStyle(.segmented)
            }
            Section(header: Text("Add-ons")) {
                Toggle("Milk", isOn: $order.milk)
                Toggle("Sugar", isOn: $order.sugar)
            }
            Section() {
                Button("Place Order") {
                    print("Order placed: \(order.size) \(order.drinkType)")
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle("My Coffee Order")
    }
    
}

