//
//  UserModel.swift
//  API test
//
//  Created by Federico Gambini on 03/08/25.
//

import Foundation

/*struct UserModel: Decodable {
    
    var id: String
    var username: String
    var email: String
    var isFirstAccess: Bool
    var firstName: String
    var lastName: String
    var dateJoined: String
}*/
struct UserModel: Decodable {
    let id: String
    let username: String
    let email: String
    let firstName: String
    let lastName: String
    let balance: Double?
    let role: String
    var isFirstAccess: Bool
    let phoneNumber: String?
    let room: String?            // <-- opzionale: il backend NON lo restituisce
    let roomNumber: String?   // <-- mappa room_number

    enum CodingKeys: String, CodingKey {
        case id, username, email, role, isFirstAccess, balance, room, phoneNumber
        case firstName = "first_name"
        case lastName  = "last_name"
        case roomNumber = "room_number"
    }
}



