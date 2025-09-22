//
//  CoffeeRunTimerView.swift
//  iOS_Assignment1
//
//  Created by Brijesh Patel on 2025-09-22.
//

import SwiftUI

//A simple countdown timer for coffee runs
struct CoffeeRunTimerView: View {
    
    @State private var timeRemaining = 300 // sminutes
    
    let timer = Timer.publish(every: 1, on: .main, in: .common)
        
    
    var body: some View {
        VStack(spacing: 20){
        Text("Coffee Run Countdown")
                .font(.headline)
            
        Text("\(timeRemaining / 60):\(String(format: "%02d", timeRemaining % 60))")
                .font(.largeTitle)
                .monospacedDigit()
            
            Button("Reset Timer") {
                timeRemaining = 300
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .onReceive(timer) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
            }
        }
    }
}
