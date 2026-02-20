//
//  HomeView.swift
//  CycleSync
//
//  Created by Lara on 12.02.2026..
//
import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack() {
            PhaseCard(
                phase: .follicular,
                currentDay: 10,
                cycleLength: 28
            )
            
            
            RecommendationsCard(
                sections: RecommendationSection.sampleData(for: .follicular)
            )
        }
        .padding(8)
    }
}

#Preview {
    HomeView()
}
