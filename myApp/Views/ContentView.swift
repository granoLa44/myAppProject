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
            Tab("Dashboard", systemImage: "house.fill") {
                    DashboardView()
                }
            Tab("Calendar", systemImage: "calendar") {
                    CalendarView()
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
