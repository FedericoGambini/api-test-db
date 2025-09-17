//
//  SingleDaySelectionView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 20/06/25.
//

import SwiftUI
import HorizonCalendar

struct SingleDaySelectionView: View {
    let calendar = Calendar.current
    @Binding var selectedDate: Date?

  var body: some View {
      VStack {
          CalendarViewRepresentable(
            calendar: calendar,
            visibleDateRange: visibleRange,
            monthsLayout: .horizontal,
            dataDependency: selectedDate
          )
          .days { day in
            let date = calendar.date(from: day.components)
            let isSelected = date == selectedDate

            let selectedColor = Color(red: 0.27, green: 0.52, blue: 0.96)       // un bel blu Apple-style
            let unselectedBorder = Color(red: 0.80, green: 0.85, blue: 0.95)    // soft blue gray

            let bgColor = isSelected ? selectedColor.opacity(0.2) : Color.clear
            let borderColor = isSelected ? selectedColor : unselectedBorder

            Text("\(day.day)")
              .font(.system(size: 18, weight: .medium))
              .foregroundColor(Color.primary)
              .frame(maxWidth: .infinity, maxHeight: .infinity)
              .background(
                RoundedRectangle(cornerRadius: 12)
                  .fill(bgColor)
              )
              .overlay(
                RoundedRectangle(cornerRadius: 12)
                  .stroke(borderColor, lineWidth: 2)
              )
              .padding(2)
          }
          .onDaySelection { day in
              if let dateAtMidnight = calendar.date(from: day.components) {
                  selectedDate = calendar.date(from: day.components)
                  let normalizedDate = calendar.date(bySettingHour: 12, minute: 0, second: 0, of: dateAtMidnight)
                  print("Selected (CET normalized):", normalizedDate ?? "nil")
                }
          }
      }
      .padding()
      .background(.clear)
      
     
    
  }

  private var visibleRange: ClosedRange<Date> {
    let startDate = calendar.date(from: DateComponents(year: 2025, month: 1, day: 1))!
    let endDate = calendar.date(from: DateComponents(year: 2026, month: 12, day: 31))!
    return startDate...endDate
  }
}
