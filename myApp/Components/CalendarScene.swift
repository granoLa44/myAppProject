//
//  CalendarScene.swift
//  myApp
//
//  Created by Lara on 17.02.2026..
//
import SwiftUI

struct CalendarScene: View {
    var body: some View {
        ScrollView() {
            CalendarView(viewModel: CalendarViewModel())

            RecommendationsCard(
                sections: RecommendationSection.sampleData(for: .follicular)
            )
        }
        
    }
}

#Preview {
    CalendarScene()
}
