//
//  CheckInView.swift
//  myApp
//
//  Created by Lara on 13.02.2026..
//

import SwiftUI

// MARK: - Models

struct CheckInItem: Identifiable {
    let id = UUID()
    let title: String
    var isCompleted: Bool
}

struct SeedCyclingItem: Identifiable {
    let id = UUID()
    let name: String
    var isCompleted: Bool
}

struct SupplementItem: Identifiable {
    let id = UUID()
    let name: String
    var isCompleted: Bool
}

// MARK: - Check-In View

struct CheckInView: View {
    @StateObject private var viewModel = CheckInViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                Color(UIColor.systemGroupedBackground)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Daily Check-In Header
                        DailyCheckInHeader(
                            streakCount: viewModel.streakCount,
                            isCompleteToday: viewModel.isAllComplete
                        )
                        .padding(.horizontal)
                        
                        // Seed Cycling Section
                        SeedCyclingSection(
                            seeds: $viewModel.seedCyclingItems,
                            currentPhase: viewModel.currentPhase
                        )
                        .padding(.horizontal)
                        
                        // Supplements Section
                        SupplementsSection(
                            supplements: $viewModel.supplementItems
                        )
                        .padding(.horizontal)
                        
                        // Streak Reminder
                        StreakReminder()
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                    }
                    .padding(.top, 10)
                }
            }
            .navigationTitle("Daily Check-In")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Daily Check-In Header

struct DailyCheckInHeader: View {
    let streakCount: Int
    let isCompleteToday: Bool
    
    var body: some View {
        VStack(spacing: 20) {
            // Title and Streak Badge
            HStack {
                Text("Daily Check-In")
                    .font(.system(size: 24, weight: .bold))
                
                Spacer()
                
                HStack(spacing: 6) {
                    Image(systemName: "flame.fill")
                        .foregroundColor(.orange)
                        .font(.system(size: 16))
                    Text("\(streakCount) day streak!")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.orange)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.orange.opacity(0.1))
                .cornerRadius(20)
            }
            
            // Completion Status
            if isCompleteToday {
                HStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.green)
                    
                    Text("Today's check-in complete! 🎉")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.green)
                }
                .frame(maxWidth: .infinity)
                .padding(16)
                .background(Color.green.opacity(0.1))
                .cornerRadius(15)
            }
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(20)
    }
}

// MARK: - Seed Cycling Section

struct SeedCyclingSection: View {
    @Binding var seeds: [SeedCyclingItem]
    let currentPhase: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Seed Cycling")
                .font(.system(size: 20, weight: .bold))
            
            VStack(spacing: 12) {
                ForEach($seeds) { $seed in
                    CheckInRow(
                        title: seed.name,
                        isCompleted: $seed.isCompleted
                    )
                }
            }
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(20)
    }
}

// MARK: - Supplements Section

struct SupplementsSection: View {
    @Binding var supplements: [SupplementItem]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Supplements")
                .font(.system(size: 20, weight: .bold))
            
            VStack(spacing: 12) {
                ForEach($supplements) { $supplement in
                    CheckInRow(
                        title: supplement.name,
                        isCompleted: $supplement.isCompleted
                    )
                }
            }
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(20)
    }
}

// MARK: - Check-In Row

struct CheckInRow: View {
    let title: String
    @Binding var isCompleted: Bool
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isCompleted.toggle()
            }
        }) {
            HStack(spacing: 12) {
                // Checkbox
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(isCompleted ? Color.clear : Color.gray.opacity(0.3), lineWidth: 2)
                        .frame(width: 24, height: 24)
                    
                    if isCompleted {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.black)
                            .frame(width: 24, height: 24)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
                
                // Title
                Text(title)
                    .font(.system(size: 16))
                    .foregroundColor(isCompleted ? .gray : .primary)
                    .strikethrough(isCompleted, color: .gray)
                
                Spacer()
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Streak Reminder

struct StreakReminder: View {
    var body: some View {
        HStack(spacing: 8) {
            Text("Complete all items daily to maintain your streak!")
                .font(.system(size: 14))
                .foregroundColor(.gray)
            
            Text("🔥")
                .font(.system(size: 16))
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(Color(UIColor.systemGray6))
        .cornerRadius(15)
    }
}

// MARK: - View Model

@MainActor
class CheckInViewModel: ObservableObject {
    @Published var streakCount: Int = 1
    @Published var currentPhase: String = "Follicular"
    @Published var seedCyclingItems: [SeedCyclingItem] = []
    @Published var supplementItems: [SupplementItem] = []
    
    init() {
        loadCheckInItems()
    }
    
    var isAllComplete: Bool {
        let allSeeds = seedCyclingItems.allSatisfy { $0.isCompleted }
        let allSupplements = supplementItems.allSatisfy { $0.isCompleted }
        return allSeeds && allSupplements
    }
    
    private func loadCheckInItems() {
        // Load seed cycling items based on phase
        // Days 1-14: Flax + Pumpkin
        // Days 15-28: Sunflower + Sesame
        seedCyclingItems = [
            SeedCyclingItem(name: "Flax seeds (1 tbsp ground)", isCompleted: true),
            SeedCyclingItem(name: "Pumpkin seeds (1 tbsp)", isCompleted: true)
        ]
        
        supplementItems = [
            SupplementItem(name: "Magnesium supplement", isCompleted: true),
            SupplementItem(name: "Iron (if taking)", isCompleted: true)
        ]
    }
}

// MARK: - Preview

#Preview {
    CheckInView()
}
