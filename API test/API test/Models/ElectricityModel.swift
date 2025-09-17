//
//  ElectricityModel.swift
//  API test
//
//  Created by Federico Gambini on 27/08/25.
//

import Foundation

struct ElectricityModel : Identifiable {
    let id = UUID() //Qui creiamo per ogni istanza un id univoco
    let cost: String //aggiunto
    let electricityConsumption: String
    let readingDate = Date() //Questo è un metodo che ci restituisce la data corrente
    let resident: String //aggiunto
    let room: String //aggiunto
    let status: String //aggiunto
}
