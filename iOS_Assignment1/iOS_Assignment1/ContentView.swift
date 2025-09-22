//
//  ContentView.swift
//  iOS_Assignment1
//
//  Created by Brijesh Patel on 2025-09-22.
//

import SwiftUI

// Homescreen with navigation to different app sections

struct ContentView: View {
    var body: some View {

            NavigationStack {
                
                VStack(spacing: 20) {
                    Text("My Coffee App")
                        .font(.largeTitle)
                        .bold()
                    NavigationLink("Record My Order") {
                        CoffeeOrderView()
                    }
                    .buttonStyle(.borderedProminent)
                    
                    NavigationLink("Team Member") {
                        TeamMemberListView ()
                    }
                    .buttonStyle(.bordered)
                    
                    NavigationLink("Coffee Run Timer") {
                        CoffeeRunTimerView()
                    }
                    .buttonStyle(.bordered)
                    
                    Spacer()
                    
                }
                .padding()
            }
        }
    }
    
    #Preview {
        ContentView()
    }
