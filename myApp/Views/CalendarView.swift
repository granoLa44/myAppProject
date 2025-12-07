//
//  CalendarView.swift
//  myApp
//
//  Created by Lara on 20.10.2025..
//
import SwiftUI

struct CalendarView: View {
    
    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 8).fill(.gray).frame(width: .infinity, height: 500)
                .overlay(alignment: .leading, content: {
                        Text("Calendar").padding()
                    }
                )
            
            RoundedRectangle(cornerRadius: 8).fill(.cyan).frame(width: .infinity, height: .infinity)
                .overlay(alignment: .leading, content: {
                    VStack{
                        Text("Day info").padding()
                    }
                })
        }
        .padding(8)
    }
}

#Preview {
    CalendarView()
}
