//
//  CalendarViewModel.swift
//  myApp
//
//  Created by Lara on 17.02.2026..
//

import SwiftUI
import UIKit

@MainActor
final class CalendarViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var selectedDate: Date = Date()
    @Published var selectedPhase: CyclePhaseModel = .follicular
    @Published var selectedCycleDay: Int = 1
    @Published var recommendationSections: [RecommendationSection] = []
    
    // MARK: - Cycle Configuration
    // In production these come from Core Data / user settings
    
    var cycleStartDate: Date
    var cycleLength: Int
    var periodLength: Int
    
    // MARK: - Init
    
    init(
        cycleStartDate: Date = Calendar.current.date(
            byAdding: .day,
            value: -10,
            to: Date()
        )!,
        cycleLength: Int = 28,
        periodLength: Int = 5
    ) {
        self.cycleStartDate = cycleStartDate
        self.cycleLength = cycleLength
        self.periodLength = periodLength
        
        updateForDate(Date())
    }
    
    // MARK: - Public Methods
    
    /// Called when user taps a date on the calendar
    func selectDate(_ date: Date) {
        selectedDate = date
        updateForDate(date)
    }
    
    /// Returns the cycle day (1-based) for any given date
    func cycleDay(for date: Date) -> Int {
        let calendar = Calendar.current
        let startOfCycleDate = calendar.startOfDay(for: cycleStartDate)
        let startOfTargetDate = calendar.startOfDay(for: date)
        let daysDiff = calendar.dateComponents([.day], from: startOfCycleDate, to: startOfTargetDate).day ?? 0
        
        // Handle dates before cycle start
        if daysDiff < 0 {
            let adjusted = daysDiff % cycleLength
            return adjusted == 0 ? cycleLength : cycleLength + adjusted
        }
        
        return (daysDiff % cycleLength) + 1
    }
    
    /// Returns the phase for any given date
    func phase(for date: Date) -> CyclePhaseModel {
        let day = cycleDay(for: date)
        return phaseType(for: day)
    }
    
    /// Returns the full CyclePhaseModel for any given date
    func phaseModel(for date: Date) -> CyclePhaseModel {
        switch phase(for: date) {
        case .menstrual:  return .menstrual
        case .follicular: return .follicular
        case .ovulation:  return .ovulation
        case .luteal:     return .luteal
        default:          return .follicular
        }
    }
    
    // MARK: - Decoration Helpers (called from UIViewRepresentable)
    
    /// Returns the SF Symbol name to use as a decoration dot for a given date
    func decorationSymbol(for date: Date) -> String {
        return phaseModel(for: date).icon
    }
    
    /// Returns the UIColor to use for a decoration for a given date
    func decorationColor(for date: Date) -> UIColor {
        switch phase(for: date) {
        case .menstrual:  return UIColor(red: 0.96, green: 0.26, blue: 0.38, alpha: 1)
        case .follicular: return UIColor(red: 0.30, green: 0.69, blue: 0.31, alpha: 1)
        case .ovulation:  return UIColor(red: 1.0,  green: 0.76, blue: 0.03, alpha: 1)
        case .luteal:     return UIColor(red: 0.25, green: 0.32, blue: 0.71, alpha: 1)
        default: return .clear
        }
    }
    
    // MARK: - Private Helpers
    
    private func updateForDate(_ date: Date) {
        let day = cycleDay(for: date)
        selectedCycleDay = day
        selectedPhase = phaseType(for: day)
        recommendationSections = RecommendationSection.sampleData(for: cyclePhaseEnum(for: selectedPhase))
    }
    
    private func phaseType(for cycleDay: Int) -> CyclePhaseModel {
        switch cycleDay {
        case 1...periodLength:
            return .menstrual
        case (periodLength + 1)...13:
            return .follicular
        case 14...17:
            return .ovulation
        default:
            return .luteal
        }
    }
    
    private func cyclePhaseEnum(for model: CyclePhaseModel) -> CyclePhase {
        switch model {
        case .follicular: return .follicular
        default: return .luteal // Only follicular and luteal are supported by RecommendationSection
        }
    }
}

