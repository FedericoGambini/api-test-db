//
//  ElectricityView.swift
//  API test
//
//  Created by Federico Gambini on 27/08/25.
//

/*import SwiftUI

struct ElectricityView: View {
    @State private var showPopOver = false
    @State private var ElectricityList: [ElectricityModel] = []
    var body: some View {
        VStack{
            VStack(spacing: 16) {
                HStack{
                    Text("Contatore")
                    Spacer()
                    Text("Valore")
                    Spacer()
                    Text("Data lettura")
                }
                ForEach(ElectricityList) {Electricity in
                    HStack{
                        Text(Electricity.Contatore)
                        Spacer()
                        Text(Electricity.Consumo)
                        Spacer()
                        Text(Electricity.date,style:.date)
                    }
                }
            }
            .padding()
            .frame(width: 345)
            .foregroundStyle(.white)
            .background(Color.white.opacity(0.05))
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
            .padding(.horizontal)
            Button {
                showPopOver = true
            } label: {
                Text("Aggiungi lettura")
                
                    .frame( maxWidth: 345, maxHeight: 40)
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
            }
            .padding(.top, 20)
            Spacer()
            .popover(isPresented: $showPopOver){Counter(ElectricityList: $ElectricityList)}
            
        }
        .frame(maxWidth: .infinity)
        .padding(.top,80)
        .navigationBarBackButtonHidden(true)
        .modifier(BackButtonModifier())
        .modifier(BackgroundViewModifier())
    }
}

#Preview {
    ElectricityView()
} */
