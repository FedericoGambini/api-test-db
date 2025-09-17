//
//  BackgroundOnBoarding.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 08/05/25.
//

import SwiftUI

struct BackgroundOnBoarding: ViewModifier {
    func body(content: Content) -> some View {
        ZStack {  //sfondo
            Color(red: 11/255, green: 26/255, blue: 24/255)
                .edgesIgnoringSafeArea(.all)
            ZStack{
                Image("flusso")
                    .resizable()
                    //.scaledToFit()
                    .aspectRatio(contentMode: .fit)
                    .containerRelativeFrame(.horizontal){size, axis in
                        size * 1.4}
                    .offset(y: 224)
                    .clipped()
            }
            content // content fa riferimento a tutto il resto della view a cui questo modifier viene assegnato (es. eccetera)
        }
    }
}
