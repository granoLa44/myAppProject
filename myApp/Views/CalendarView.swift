//
//  CalendarView.swift
//  myApp
//
//  Created by Lara on 20.10.2025..
//

import SwiftUI
import UIKit

// MARK: - UICalendarView Wrapper

struct CalendarView: UIViewRepresentable {

    @ObservedObject var viewModel: CalendarViewModel

    // MARK: - Make

    func makeUIView(context: Context) -> UICalendarView {
        let calendarView = UICalendarView()
        calendarView.delegate = context.coordinator
        calendarView.calendar = Calendar.current
        calendarView.locale = Locale.current
        calendarView.fontDesign = .rounded
        calendarView.tintColor = UIColor(red: 1.0, green: 0.42, blue: 0.62, alpha: 1)

        // Single date selection
        let selection = UICalendarSelectionSingleDate(delegate: context.coordinator)
        calendarView.selectionBehavior = selection

        // Pre-select today
        let todayComponents = Calendar.current.dateComponents([.year, .month, .day], from: Date())
        selection.selectedDate = todayComponents

        return calendarView
    }

    // MARK: - Update

    func updateUIView(_ uiView: UICalendarView, context: Context) {
        // Reload decorations when cycle data changes
        let visibleComponents = uiView.visibleDateComponents
        if let month = visibleComponents.month, let year = visibleComponents.year {
            // Reload all days in the visible month
            let calendar = Calendar.current
            var components = DateComponents()
            components.year = year
            components.month = month

            if let firstDay = calendar.date(from: components),
               let range = calendar.range(of: .day, in: .month, for: firstDay) {

                let dayComponents: [DateComponents] = range.compactMap { day in
                    var dc = DateComponents()
                    dc.year = year
                    dc.month = month
                    dc.day = day
                    return dc
                }

                uiView.reloadDecorations(forDateComponents: dayComponents, animated: false)
            }
        }
    }

    // MARK: - Coordinator

    func makeCoordinator() -> Coordinator {
        Coordinator(viewModel: viewModel)
    }

    final class Coordinator: NSObject, UICalendarViewDelegate, UICalendarSelectionSingleDateDelegate {

        let viewModel: CalendarViewModel

        init(viewModel: CalendarViewModel) {
            self.viewModel = viewModel
        }

        // MARK: - UICalendarViewDelegate — Decorations

        func calendarView(
            _ calendarView: UICalendarView,
            decorationFor dateComponents: DateComponents
        ) -> UICalendarView.Decoration? {

            guard
                let year  = dateComponents.year,
                let month = dateComponents.month,
                let day   = dateComponents.day
            else { return nil }

            var comps       = DateComponents()
            comps.year      = year
            comps.month     = month
            comps.day       = day
            guard let date  = Calendar.current.date(from: comps) else { return nil }

            let symbol      = viewModel.decorationSymbol(for: date)
            let color       = viewModel.decorationColor(for: date)
            let image       = UIImage(systemName: symbol)?
                                .withRenderingMode(.alwaysOriginal)
                                .withTintColor(color)

            return .image(image, color: color, size: .small)
        }

        // MARK: - UICalendarSelectionSingleDateDelegate — Tap

        func dateSelection(
            _ selection: UICalendarSelectionSingleDate,
            didSelectDate dateComponents: DateComponents?
        ) {
            guard
                let dateComponents,
                let date = Calendar.current.date(from: dateComponents)
            else { return }

            // Push update to ViewModel on main actor
            Task { @MainActor in
                viewModel.selectDate(date)
            }
        }

        func dateSelection(
            _ selection: UICalendarSelectionSingleDate,
            canSelectDate dateComponents: DateComponents?
        ) -> Bool {
            return true // all dates are selectable
        }
    }
}
