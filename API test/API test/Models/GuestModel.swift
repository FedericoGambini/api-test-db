//
//  GuestModel.swift
//  API test
//
//  Created by Federico Gambini on 05/09/25.
//


import Foundation

struct GuestModel: Codable, Identifiable{
    let id: String? // aggiungiamo già uesto così l'utente potrà reperire i dati che ha inserito
    let name: String
    let status: GuestStatus
    let document: String
    let documentNumber: String
    let nights: Int
    let resident: String
    let room: String
}

enum GuestStatus: String, Codable {
    
    case pending = "pending"
    case approved = "approved"
    case rejected = "rejected"
    case delivered = "delivered"
    case received = "received"
}
