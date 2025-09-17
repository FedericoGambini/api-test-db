//
//  Button.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 15/05/25.
//

import SwiftUI

struct PrimaryButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame( maxWidth: .infinity, maxHeight: 40)
            .foregroundColor(.white)
            .background(Color(hex:"#58BBA2"))
            .cornerRadius(30)
            .fontWeight(.medium)
    }
}

struct SecondaryButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame( maxWidth: .infinity, maxHeight: 40)
            .foregroundColor(.white)
            .background(Color(hex:"#58BBA2"))
            .cornerRadius(30)
            .fontWeight(.bold)
    }
}

struct Prova: View {
    var body: some View {
        Button("Hello, World!") {
            print("Ciao")
        }
        .buttonStyle(PrimaryButton())
    }
    
}

#Preview {
    Prova()
}
