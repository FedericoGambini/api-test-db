//
//  PackageModel.swift
//  API test
//
//  Created by Federico Gambini on 04/08/25.
//

import Foundation

/*struct PackageModel: Codable, Identifiable { // Ci serve per ragruppare i dati di form in un unico oggetto. Identifiable per andare a recuperare i dettagli del pacchetto in particolare
    let id: String? //Con "?" noi andiamo a indicare che la variable è di tipo optional ovvero che può avere valore nullo o la tipologia di dato che le è stato assegnato
    let room: String?
    let sender: String
    let arrivalDate: Date
    let status: PackageStatus //(arrivato o no)
    let notes: String
    let storage: String //aggiunto
    let resident: String //aggiunto
     
}
enum PackageStatus: String, Codable{
    case IN_CONSEGNA = "In Consegna"
    case CONSEGNATO = "Consegnato"
    case RITIRATO = "Ritirato"

}*/

struct PackageModel: Codable, Identifiable{
    let id: String?
    //let resident: String
    let room: String
    let status: PackageStatusCode
    let sender: String
    let arrivalDate: Date
    let storage: String
    let notes: String?
}

// I "codici" devono combaciare con le choices del backend
enum PackageStatusCode: String, Codable {
    case PENDING = "pending"
    case APPROVED = "approved"
    case REJECTED = "rejected"
    case DELIVERED = "delivered"
    case RECEIVED = "received"
}

/*{
 "apartment": "78b0a98b-f30a-4475-b127-d25099d0498a",
 "status": "In Consegna",
 "sender": "Amazon",
 "arrivalDate": "2025-08-01",
 "storage": "Locker A",
 "notes": "Consegnato da corriere alle 10:00",
 "resident": "46ded3d7-d6ed-40f9-8f9d-30132779e1f3"
}*/

