//
//  MultipleDaySelectionView.swift
//  API test
//
//  Created by Federico Gambini on 05/09/25.
//

import SwiftUI
import HorizonCalendar
import UIKit

struct MultipleDaySelectionView: View {
    let calendar = Calendar.current
    @Binding var selectedRangeStart: Date?
    @Binding var selectedRangeEnd: Date?

    var selectedRange: ClosedRange<Date>? {
        guard let start = selectedRangeStart, let end = selectedRangeEnd else { return nil }
        return start <= end ? start...end : end...start
    }

    var body: some View {
        VStack {
            CalendarViewRepresentable(
                calendar: calendar,
                visibleDateRange: visibleRange,
                monthsLayout: .horizontal,
                dataDependency: selectedRange
            )
            .days { day in
                let date = calendar.date(from: day.components)!
                let isSelectedEdge = calendar.isDate(date, inSameDayAs: selectedRangeStart ?? Date()) ||
                                     calendar.isDate(date, inSameDayAs: selectedRangeEnd ?? Date())

                let selectedColor = Color(red: 0.27, green: 0.52, blue: 0.96)
                let unselectedBorder = Color(red: 0.80, green: 0.85, blue: 0.95)

                Text("\(day.day)")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.primary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(isSelectedEdge ? selectedColor.opacity(0.2) : .clear)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelectedEdge ? selectedColor : unselectedBorder, lineWidth: 2)
                    )
                    .padding(2)
                    .onTapGesture {
                        handleSelection(date: date)
                    }
                
            }
            .dayRanges(for: selectedRange.map { [$0] } ?? []) { context in
                DayRangeIndicatorViewRepresentable(
                    framesOfDaysToHighlight: context.daysAndFrames.map { $0.frame })
            }
            .verticalDayMargin(4)
            .horizontalDayMargin(4)
            
            
        }
        .padding()
    }

    private func handleSelection(date: Date) {
        if selectedRangeStart == nil || (selectedRangeStart != nil && selectedRangeEnd != nil) {
            // Inizia una nuova selezione
            selectedRangeStart = date
            selectedRangeEnd = nil
        } else {
            // Completa la selezione
            selectedRangeEnd = date
            guard let range = selectedRangeStart else { return }
            
        }
    }

    private var visibleRange: ClosedRange<Date> {
        let startDate = calendar.date(from: DateComponents(year: 2025, month: 1, day: 1))!
        let endDate = calendar.date(from: DateComponents(year: 2026, month: 12, day: 31))!
        return startDate...endDate
    }
}


struct DayRangeIndicatorViewRepresentable: UIViewRepresentable {

  let framesOfDaysToHighlight: [CGRect]

  func makeUIView(context: Context) -> DayRangeIndicatorView {
    DayRangeIndicatorView(indicatorColor: UIColor.systemBlue.withAlphaComponent(0.15))
  }

  func updateUIView(_ uiView: DayRangeIndicatorView, context: Context) {
    uiView.framesOfDaysToHighlight = framesOfDaysToHighlight
  }

}

final class DayRangeIndicatorView: UIView {

  private let indicatorColor: UIColor

  init(indicatorColor: UIColor) {
    self.indicatorColor = indicatorColor
    super.init(frame: .zero)
    backgroundColor = .clear
  }

  required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

  var framesOfDaysToHighlight = [CGRect]() {
    didSet {
      guard framesOfDaysToHighlight != oldValue else { return }
      setNeedsDisplay()
    }
  }

  override func draw(_ rect: CGRect) {
    let context = UIGraphicsGetCurrentContext()
    context?.setFillColor(indicatorColor.cgColor)

    // Get frames of day rows in the range
    var dayRowFrames = [CGRect]()
    var currentDayRowMinY: CGFloat?
    for dayFrame in framesOfDaysToHighlight {
      if dayFrame.minY != currentDayRowMinY {
        currentDayRowMinY = dayFrame.minY
        dayRowFrames.append(dayFrame)
      } else {
        let lastIndex = dayRowFrames.count - 1
        dayRowFrames[lastIndex] = dayRowFrames[lastIndex].union(dayFrame)
      }
    }

    // Draw rounded rectangles for each day row
    for dayRowFrame in dayRowFrames {
      let roundedRectanglePath = UIBezierPath(roundedRect: dayRowFrame, cornerRadius: 12)
      context?.addPath(roundedRectanglePath.cgPath)
      context?.fillPath()
    }
  }

}
