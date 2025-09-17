//
//  PackagesView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 13/05/25.
//

import SwiftUI

struct PackagesView: View {
    @State private var showingPopover = false
    @State private var sender: String = ""
    @State private var selectedDate: Date? = nil // è un dato di tipologia data che di default ha valore nullo
    @StateObject private var packageVM = PackageViewModel()
    @State private var notes: String = ""
    let user = UserViewModel.shared.user

    var body: some View {
        VStack {
            VStack(spacing: 16) {
                HStack {
                    Text("Mittente")
                    Spacer()
                    Text("Stato")
                    Spacer()
                    Text("Arrivo")
                }

                ForEach(packageVM.packagesList) { pkg in // Contenuto Tabella
                    HStack {
                        Text(pkg.sender)
                        Spacer()
                        Text(pkg.status.rawValue.capitalized)
                        Spacer()
                        Text(pkg.arrivalDate, style: .date)
                    }
                }
                .listStyle(.inset)
            }
            .padding()
            .frame(maxWidth: 345)
            .foregroundStyle(.white)
            .background(Color.white.opacity(0.05))
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
            .padding(.horizontal)
            .padding(.top, 80)

            Button("Add package") {
                showingPopover = true
            }
            .frame(maxWidth: 345, maxHeight: 40)
            .foregroundColor(.white)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex: "#1A332F"), Color(hex: "#2D5650")]),
                    startPoint: .bottomTrailing,
                    endPoint: .topLeading
                )
            )
            .cornerRadius(30)
            .fontWeight(.medium) // testo in maiuscolo
            .padding(.top, 20)

            Spacer()
                .popover(isPresented: $showingPopover) {
                    VStack(alignment: .leading, spacing: 12) {
                        TextField("Sender", text: $sender)
                            .textFieldStyle(RoundedBorderTextFieldStyle())

                        SingleDaySelectionView(selectedDate: $selectedDate) // Calendario nel popover. selectedDate assume un valore nel momento in cui l'utente clicca una data

                        TextField("Notes", text: $notes)
                            .textFieldStyle(RoundedBorderTextFieldStyle())

                        HStack {
                            Spacer()
                            Button(action: {
                                if let date = selectedDate, !sender.isEmpty { // in questa riga diciamo che selectedDate d'ora in poi viene chiamato date
                                    let package = PackageModel( // package è un'istanza di PackageModel
                                        id: nil, // con questo dichiariamo che l'id è nullo perché è il database che assegna l'id
                                        //resident: user?.id ?? "",
                                        room: "19d084fb3f74449eb2ec32c74af14cf1", // Room1 su sequelace  Noi abbiamo scritto l'id perché Lorenzo non l'ha finito
                                        status: .PENDING,
                                        sender: sender,
                                        arrivalDate: date,
                                        storage: "magazino",
                                        notes: notes.isEmpty ? "no Notes" : notes
                                    )

                                    /*
                                     {
                                         "apartment": "78b0a98b-f30a-4475-b127-d25099d0498a",
                                         "status": "In Consegna",
                                         "sender": "Amazon",
                                         "arrivalDate": "2025-08-01",
                                         "storage": "Locker A",
                                         "notes": "Consegnato da corriere alle 10:00",
                                         "resident": "46ded3d7-d6ed-40f9-8f9d-30132779e1f3"
                                     }
                                     */

                                    packageVM.registerPackage(parameters: package)
                                // parameters è quello che verrà mandato al database
                                    // Let Parameters va passato al metodo registerPackage di PackageViewModel
                                    packageVM.getAllPackages()
                                }
                            }) {
                                Text("Conferma")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(
                                        Capsule()
                                            .fill(Color.accentColor)
                                            .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                                    )
                            }
                        }
                        .presentationBackground(.ultraThinMaterial)
                    }
                    .padding()
                    .frame(width: 300)
                }
        }
        .frame(maxWidth: .infinity)
        .navigationBarBackButtonHidden(true)
        //.modifier(BackButtonModifier())
        //.modifier(BackgroundViewModifier())
        .background(.black)
        .onAppear { packageVM.getAllPackages() }
    }
}

#Preview {
    PackagesView()
}
