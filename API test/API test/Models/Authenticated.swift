//
//  Authenticated.swift
//  API test
//
//  Created by Federico Gambini on 03/08/25.
//

import Foundation
// con i model andiamo a strutturare le nostre risposte (i messaggi che mandiamo ai database e viceversa), non è tanto un ponte ma più come una guida. Usa i seguenti termini, con i seguenti nomi.

class Authenticated: ObservableObject { // è ObservableObject perchè ci importa capire quando una delle sue variabili cambia valore
    @Published var authenticated: Bool = false
    
}
