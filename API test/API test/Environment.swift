//
//  Environment.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 15/05/25.
//
// Quì dentro mettiamo quei dati che ci servono in diversi punti dell'applicazione, mettere quei dati qui dentro ci aiuta ad evitare i problemi umani in questo caso sono "API_PROTOCOL" e "API_BASE_URL" che con la riga 19 vengono uniti per creare il nostro url di base (http://127.0.0.1:8000)
import SwiftUI

struct Environment {
    static var baseURL: String {
        guard
            let proto = Bundle.main.object(forInfoDictionaryKey: "API_PROTOCOL") as? String,
            let host = Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as? String
        else {
            fatalError("Missing API_PROTOCOL and API_BASE_URL in configuration file ")
        }
        print("Base URL: \(proto)://\(host)")
        return "\(proto)://\(host)"
    }
}
