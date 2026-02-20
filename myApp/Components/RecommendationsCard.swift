//
//  RecommendationsCard.swift
//  myApp
//
//  Created by Lara on 16.02.2026..
//

import SwiftUI

// MARK: - Recommendation Models

enum RecommendationCategory: String, CaseIterable, Identifiable {
    case food, seeds, supplements, social, activity
    
    var id: Self { self }
    var displayName: String {
        switch self {
        case .food: return "Food"
        case .seeds: return "Seeds"
        case .supplements: return "Supps"
        case .social: return "Social"
        case .activity: return "Activity"
        }
    }
    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .seeds: return "leaf"
        case .supplements: return "pills"
        case .social: return "person.2"
        case .activity: return "dumbbell"
        }
    }
}

enum CyclePhase: String, CaseIterable, Identifiable {
    case follicular, luteal
    var id: Self { self }
}

struct RecommendationItem: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let badge: String?
}

struct InfoBoxStyle {
    let textColor: Color
    let backgroundColor: Color
}

struct RecommendationSection: Identifiable {
    let id = UUID()
    let category: RecommendationCategory
    let icon: String
    let title: String
    let items: [RecommendationItem]
}

// MARK: - Main Recommendations View

struct RecommendationsCard: View {
    let sections: [RecommendationSection]
    @State private var selectedCategory: RecommendationCategory = .food
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Todays recommendations")
                .font(.title).bold()
            
            VStack(alignment: .leading, spacing: 12) {
                // Segmented Control
                Picker("Category", selection: $selectedCategory) {
                    ForEach(RecommendationCategory.allCases) { category in
                        Text(category.displayName)
                            .tag(category)
                    }
                }
                .pickerStyle(.segmented)
                
                // Content
                ScrollView {
                    if let section = sections.first(where: { $0.category == selectedCategory }) {
                        RecommendationContent(section: section)
                    }
                }
            }
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 12)
        .background(.background)
        .cornerRadius(24)
    }
}

// MARK: - Recommendation Content

struct RecommendationContent: View {
    let section: RecommendationSection
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            HStack(spacing: 6) {
                Image(systemName: section.icon)
                    .font(.title3)
                
                Text(section.title)
                    .font(.title2)
            }
            
            // Recommendation Items
            VStack(spacing: 8) {
                ForEach(section.items) { item in
                    RecommendationItemCard(item: item)
                }
            }
        }
        .padding(8)
    }
}

// MARK: - Recommendation Item Card

struct RecommendationItemCard: View {
    let item: RecommendationItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.title)
                .font(.headline)
            
            Text(item.description)
                .font(.caption)

        }
        
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(UIColor.systemGray6))
        .cornerRadius(16)
    }
}


// MARK: - Preview

#Preview("Food Recommendations") {
    RecommendationsCard(
        sections: RecommendationSection.sampleData(for: .follicular)
    )
//    .padding()
//    .background(Color(UIColor.systemGroupedBackground))
}

//#Preview("Seeds Tab") {
//    struct PreviewWrapper: View {
//        @State private var selectedCategory: RecommendationCategory = .seeds
//        
//        var body: some View {
//            RecommendationsCard(
//                sections: RecommendationSection.sampleData(for: .luteal)
//            )
//            .padding()
//            .background(Color(UIColor.systemGroupedBackground))
//        }
//    }
//    
//    return PreviewWrapper()
//}

//#Preview("All Categories") {
//    ScrollView {
//        VStack(spacing: 20) {
//            ForEach(RecommendationCategory.allCases) { category in
//                Text(category.displayName)
//                    .font(.headline)
//                
//                if let section = RecommendationSection.sampleData(for: .follicular)
//                    .first(where: { $0.category == category }) {
//                    RecommendationContent(section: section)
//                }
//            }
//        }
//        .padding()
//    }
//    .background(Color(UIColor.systemGroupedBackground))
//}



extension RecommendationSection {
    // This is a stub for preview/sample data. Replace with your actual logic or data.
    static func sampleData(for phase: CyclePhase) -> [RecommendationSection] {
        [
            RecommendationSection(
                category: .food,
                icon: "fork.knife",
                title: "Food Suggestions",
                items: [
                    RecommendationItem(title: "Oats", description: "Great for Follicular phase", badge: "High Fiber"),
                    RecommendationItem(title: "Avocado", description: "Rich in healthy fats", badge: nil)
                ],
            ),
            RecommendationSection(
                category: .supplements,
                icon: "pill",
                title: "Supplements",
                items: [
                    RecommendationItem(title: "Magnesium bisglycinate", description: "Support hormone balance", badge: nil)
                ],
            ),
            RecommendationSection(
                category: .seeds,
                icon: "leaf",
                title: "Seed cycling protocol",
                items: [
                    RecommendationItem(title: "Flax seeds", description: "Support hormone balance", badge: nil)
                ],
            ),
            RecommendationSection(
                category: .social,
                icon: "person.2",
                title: "Social & Life activities",
                items: [
                    RecommendationItem(title: "Lead meetings", description: "Communication skills are peak", badge: nil)
                ],
            ),
            RecommendationSection(
                category: .activity,
                icon: "dumbbell",
                title: "Physical activities",
                items: [
                    RecommendationItem(title: "Intense strength", description: "Lift heavier weights", badge: nil)
                ],
            )
        ]
    }
}
