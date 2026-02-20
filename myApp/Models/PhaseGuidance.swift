//
//  PhaseGuidance.swift
//  myApp
//
//  Created by Lara on 16.02.2026..
//
import SwiftUI

struct PhaseGuidanceModel: Identifiable {
    let id = UUID()
    let type: String // Enum?: .activity/.movement/.sport, .social, .food, .energyLevel, .supplements, .seeds
    let title: String
    let description: String
}

