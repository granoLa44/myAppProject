//
//  PhaseCard.swift
//  myApp
//
//  Created by Lara on 16.02.2026..
//
import SwiftUI


// MARK: - Phase Card Component
struct PhaseCard: View {
    let phase: CyclePhaseModel
    let currentDay: Int
    let cycleLength: Int
    
    var body: some View {
        VStack(spacing: 20) {

            HStack(alignment: .top, spacing: 16) {
                PhaseIcon(
                    iconName: phase.icon,
                    color: phase.textColor
                )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(phase.displayName)
                        .font(.title).bold()
                        .foregroundColor(phase.color)
                    
                    Text("Day \(currentDay) of \(cycleLength)")
                        .font(.callout)
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
            
            // Description
            Text(phase.description)
                .font(.callout)
                .lineSpacing(3)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            // Energy Level and Focus Area
            HStack(alignment: .top) {
                PhaseDetailColumn(
                    title: "Energy Level",
                    value: phase.energyLevel
                )
                
                Spacer()
                
                PhaseDetailColumn(
                    title: "Focus Area",
                    value: phase.focusArea
                )
                
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(phase.color).opacity(0.15)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(phase.color, lineWidth: 1)
        )
    }
}

// MARK: - Phase Icon
struct PhaseIcon: View {
    let iconName: String
    let color: Color
    let size: CGFloat
    
    init(iconName: String, color: Color, size: CGFloat = 56) {
        self.iconName = iconName
        self.color = color
        self.size = size
    }
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.white)
                .frame(width: size, height: size)
            
            Image(systemName: iconName)
                .font(.system(size: size * 0.5, weight: .semibold))
                .foregroundColor(color)
        }
    }
}

// MARK: - Phase Detail Column
struct PhaseDetailColumn: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 15))
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}


// MARK: - Preview

#Preview("All Phases") {
    ScrollView {
        VStack(spacing: 20) {
            PhaseCard(
                phase: .menstrual,
                currentDay: 2,
                cycleLength: 28
            )
            
            PhaseCard(
                phase: .follicular,
                currentDay: 10,
                cycleLength: 28
            )
            
            PhaseCard(
                phase: .ovulation,
                currentDay: 14,
                cycleLength: 28
            )
            
            PhaseCard(
                phase: .luteal,
                currentDay: 22,
                cycleLength: 28
            )
        }
        .padding()
    }
    .background(.background)
}
