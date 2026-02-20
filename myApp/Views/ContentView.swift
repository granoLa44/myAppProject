//
//  ContentView.swift
//  myApp
//
//  Created by Lara on 16.10.2025..
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                    HomeView()
                }
            Tab("Calendar", systemImage: "calendar") {
                CalendarScene()
                }
            Tab("Goals", systemImage: "checklist.rtl") {
                    GoalsView()
                }
            Tab("Blog", systemImage: "book.pages") {
                    BlogView()
                }
        }
    }
}

#Preview {
    ContentView()
}
