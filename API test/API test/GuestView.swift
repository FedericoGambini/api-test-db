//
//  GuestView.swift
//  API test
//
//  Created by Federico Gambini on 05/09/25.
//

import SwiftUI

enum CalendarMode: Identifiable {
    case single, multiple

    var id: Int {
        switch self {
        case .single: return 1
        case .multiple: return 2
        }
    }
}

struct GuestView: View {
    @State private var name: String = ""
    @State private var documentType: String = ""
    @State private var documentNumber: String = ""
    @State private var selectedDate: Date? = nil
    @State private var selectedRangeStart: Date?
    @State private var selectedRangeEnd: Date?
    @State private var activeSelection: CalendarMode? = nil
    @State private var previousSelection: CalendarMode? = nil
    @State private var openPopover: Bool = false
    @StateObject private var guestVM: GuestViewModel = GuestViewModel()
    @State private var nights: Int = 0

    var body: some View {
        VStack {
            VStack{
                
                TextField("Name", text: $name)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .padding(.bottom, 24)
                    .colorInvert()
                TextField("Document type", text: $documentType)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .padding(.bottom, 24)
                    .colorInvert()
                TextField("Document Number", text: $documentNumber)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .padding(.bottom, 24)
                    .colorInvert()
                
                
                if let date = selectedDate,
                   selectedRangeStart == nil,
                   selectedRangeEnd == nil {
                    Text("Selected date: \(date.formatted(date: .long, time: .omitted))")
                        .font(.headline)
                        .foregroundColor(.white)
                    Button("Modifica data") {
                        selectedDate = nil
                    }
                } else if let rangeStart = selectedRangeStart,
                          let rangeEnd = selectedRangeEnd {
                    Text("Selected range: from \(rangeStart.formatted(date: .long, time: .omitted)) to \(rangeEnd.formatted(date: .long, time: .omitted))")
                        .font(.headline)
                        .foregroundColor(.white)
                    Button("Modifica data") {
                        selectedRangeStart = nil
                        selectedRangeEnd = nil
                    }
                } else {
                    Button("Seleziona un solo giorno") {
                        previousSelection = activeSelection
                        activeSelection = .single
                    }
                    
                    Button("Seleziona un intervallo") {
                        previousSelection = activeSelection
                        activeSelection = .multiple
                    }
                }
                
                Button("Conferma") {
                    guestVM.registerGuest(name: name, document: documentType, documentNumber: documentNumber, nights: 2)
                }
                .frame(maxWidth: 345, maxHeight: 40)
                .foregroundColor(.white)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [Color(hex:"#1A332F"), Color(hex:"#2D5650")]),
                        startPoint: .bottomTrailing,
                        endPoint: .topLeading
                    )
                )
                .cornerRadius(30)
                .fontWeight(.medium)  //testo in maiuscolo
                .padding(.top, 20)
                Spacer()
                
            }
            .frame(maxWidth: 345)
            .padding(.top, 80)
        }
        .frame(maxWidth: .infinity)
        .navigationBarBackButtonHidden(true)
        //.modifier(BackButtonModifier())
        //.modifier(BackgroundViewModifier())
        .background(Color(hex: "#000000"))
        .popover(item: $activeSelection) { mode in
            Group {
                switch mode {
                case .single:
                    SingleDaySelectionView(selectedDate: $selectedDate)
                        .onDisappear {
                            handlePopoverDismiss()
                        }
                case .multiple:
                    MultipleDaySelectionView(selectedRangeStart: $selectedRangeStart, selectedRangeEnd: $selectedRangeEnd)
                        .onDisappear {
                            handlePopoverDismiss()
                        }
                }
            }
        }
    }

    private func handlePopoverDismiss() {
        guard let active = activeSelection else { return }

        switch active {
        case .single:
            // If mode changed to single, clear range
            if previousSelection != .single {
                selectedRangeStart = nil
                selectedRangeEnd = nil
            }
        case .multiple:
            // If mode changed to multiple, clear single date
            if previousSelection != .multiple {
                selectedDate = nil
            }
        }

        previousSelection = nil
    }
}


#Preview {
    GuestView()
}
