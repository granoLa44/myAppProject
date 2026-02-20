//
//  ToDoListView.swift
//  myApp
//
//  Created by Lara on 21.10.2025..
//
import SwiftUI

struct ToDoListView: View {
    @State private var todos = [
            TaskModel(title: "Get a coffee with Michelle", isCompleted: false),
            TaskModel(title: "Go to the gym - HIIT workout", isCompleted: true),
            TaskModel(title: "Buy spinach", isCompleted: false)
        ]
//    [String]()
    
    var body: some View {
        CardView(header:
                    {
            HStack() {
                Text("Todays to-do")
                Spacer()
            }
            .padding()
            .font(.title)
            .fontWeight(.bold)
            .frame(maxWidth: .infinity)
            .background(Color.accentColor)
        }
        ) {
            VStack(spacing: 10) {
                ForEach($todos) {$todo in
                    Button(action: {
                        withAnimation {
                            todo.isCompleted.toggle()
                        }
                    } ){
                        HStack(alignment: .top) {
                            Image(systemName: todo.isCompleted ? "checkmark.circle.fill": "circle")
                                .foregroundStyle(Color.secondary)

                            Text(todo.title)
                                .strikethrough(todo.isCompleted)
                                .multilineTextAlignment(.leading)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    ToDoListView()
}
