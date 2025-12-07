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

                HStack {
                    Text("Hi, Jane!")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Spacer()
                    Circle()
                        .fill(Color.pink.opacity(0.6))
                        .frame(width: 50, height: 50)
                        .overlay(
                            Image(systemName: "person.fill")
                                .foregroundColor(.white)
                        )
                }
//                .padding(.horizontal)
                .padding(.top)
                
                Text("Today is day 10 of your menstrual cycle. You're now in folicular phase.")
                    .font(.headline)
                    .frame(maxWidth: .infinity, maxHeight: 100, alignment: .leading)
                
                CardView(
                    header: {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Focus:")
                                .underline()
                            Text("Connection".uppercased())
                                .font(.title2)
                                .fontWeight(.semibold)
                        }
                        .padding()
                    },
                    content: {
                        Group {
                            Text("Your energy is growing in this phase - use it to start or try something new.")
                        }
                        .padding()
                    },
                    imageContent: {
                        Image("spring")
                    },
                    showDivider: true
                )
                
                
                VStack(alignment: .leading) {
                    Group {
                        Text("🥦 Diet: feed your hormones")
                            .font(.headline)
                        Text("Focus on getting zinc-rich foods like nuts, seeds, and leafy greens.")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                Divider()
                VStack(alignment: .leading) {
                    Group {
                        Text("🏋🏻‍♀️ Movement: use your energy")
                            .font(.headline)
                        Text("Your body is at its peak energy - plan a strength or a HIIT workout.")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                Divider()
                
                ToDoListView()
            }
            .padding()
            .frame(maxWidth: .infinity)
        }
        .background(Color.accentColor.opacity(0.4))
    }
}

#Preview {
    DashboardView()
}
