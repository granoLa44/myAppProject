//
//  CyclePhaseModel.swift
//  myApp
//
//  Created by Lara on 16.02.2026..
//
import SwiftUI

struct CyclePhaseModel: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let displayName: String
    let icon: String
    let color: Color
    let textColor: Color
    let description: String
    let energyLevel: String
    let focusArea: String
}

extension CyclePhaseModel {
    static let menstrual = CyclePhaseModel(
        name: "MENSTRUAL",
        displayName: "Menstrual Phase",
        icon: "drop",
        color: .red,
        textColor: .red,
        description: "Hormone levels are low, and your uterine lining is shed. Prioritize rest and gentle movement.",
        energyLevel: "Low",
        focusArea: "Rest & Self-care"
    )
    static let follicular = CyclePhaseModel(
        name: "FOLLICULAR",
        displayName: "Follicular Phase",
        icon: "leaf",
        color: .green,
        textColor: .green,
        description: "Hormones start to rise and energy increases. This is a time of renewal and growth—great for creativity, new projects, and learning.",
        energyLevel: "Rising",
        focusArea: "Creativity & Planning"
    )
    static let ovulation = CyclePhaseModel(
        name: "OVULATION",
        displayName: "Ovulation Phase",
        icon: "sun.max",
        color: .yellow,
        textColor: .yellow,
        description: "Peak hormone levels may make you feel vibrant, social, and energetic. Communication and collaboration come naturally.",
        energyLevel: "High",
        focusArea: "Communication & Socializing"
    )
    static let luteal = CyclePhaseModel(
        name: "LUTEAL",
        displayName: "Luteal Phase",
        icon: "moon",
        color: .blue,
        textColor: .blue,
        description: "Hormone levels fluctuate, and premenstrual symptoms may appear. It's helpful to focus on organization, completion, and self-care.",
        energyLevel: "Variable, dropping",
        focusArea: "Organization & Self-care"
    )
}

