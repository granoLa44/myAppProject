//
//  DashboardView.swift
//  myApp
//
//  Created by Lara on 20.10.2025..
//
import SwiftUI

struct DashboardView: View {
    struct Task: Identifiable, Hashable {
        let name: String
        let id = UUID()
    }
    
    
    private var myTasks = [
        Task(name: "Popiti vitamine!"),
        Task(name: "Oprati veš"),
        Task(name: "Nazvati zubara"),
        Task(name: "Napraviti navigaciju u app"),
    ]
    @State private var multiSelection = Set<UUID>()
    
    var body: some View {
        ScrollView{
            VStack(spacing: 20) {
                
                
            }
            .background(Color.accentColor.opacity(0.4))
        }
    }
}
#Preview {
    DashboardView()
}
