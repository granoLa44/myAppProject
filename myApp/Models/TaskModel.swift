//
//  TodoModel.swift
//  myApp
//
//  Created by Lara on 03.12.2025..
//
import Foundation

struct TaskModel: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool
}
