//
//  GuestViewModel.swift
//  API test
//
//  Created by Federico Gambini on 05/09/25.
//

import Foundation
import Alamofire // per la comunicazione api
import SwiftKeychainWrapper
// tutti i file VM sono classi perchè andiamo a definire i metodi(funzioni più complesse relative alla manipolazioni di dati con il database) mentre Views e Models sono Struct
class GuestViewModel: ObservableObject {
    private let urlString = Environment.baseURL + "/api/guests/" //
    @Published private var responseMessage: String = "" // Variabile con la quale ci teniamo da parte momentaneamente la risposta del database
    private var headers: HTTPHeaders? { // HTTPHeaders è un modo con il quale facciamo riferimento alle variabili di tipo headers quando usiamo alamofire che è una libreria che ci aiuta con la comunicazione api
        guard let token = KeychainWrapper.standard.string(forKey: "accessToken") else {
            print ("Errore nel reperimento del token")
            
            return nil //abbiamo messo questa riga così la nostra variabile opzionale assume valore nil
            
        }
        return [
            "Authorization": "Bearer \(token)",
            "Accept": "application/json"
        ] // arriviamo a quersto return nel caso non entri nell'else -> Creiamo il nostro accessToken e con Authorization noi diciamo chi sta compiendo queste azioni di salvataggio o recupero dati e con Accept diciamo che la comunicazione tra noi e il database avverrà nella seguente lingua ovvero "application/json"
    }
    let user = UserViewModel.shared.user //Quì creiamo una variabile il cui valore è uguale al valore di user in userVM Quindi questo valore è uguale per tutta l'applicazione
    
    
    func registerGuest(name: String, document: String, documentNumber: String,  nights: Int) {
        guard let headers = headers else { //Qui stiamo recuperando gli headers in alto
            return
        }
        let parameters = GuestModel(
             id: nil,
             name: name,
             status: .pending,
             document: document,
             documentNumber: documentNumber,
             nights: nights,
             resident: user?.id ?? "",
             room: "11d8750498ec4b2aa6d4bd659bf2dc44"
        )
        let encoder = JSONEncoder() // JSONEncoder() è il traduttore per per il json che non capisce il linguaggio swift ( si può fare di creare una classe in un file a parte che si occupa della traduzione da json a swift e viceversa)
        let formatter = DateFormatter() //  DateFormatter() è il traduttore per per il json che non capisce il linguaggio swift (in particolare le variabili di tipologia data)
        formatter.dateFormat = "yyyy-MM-dd"
        encoder.dateEncodingStrategy = .formatted(formatter) //specifichiao ad encoder come trattare le date
        AF.request(urlString, method: .post, parameters: parameters, encoder: JSONParameterEncoder(encoder: encoder), headers: headers)
            .validate()
            .responseString { response in
                DispatchQueue.main.async {
                    switch response.result {
                        case .success(let responseString):
                        self.responseMessage = "Registrazione riuscita:\n\(responseString)"
                        print(self.responseMessage)
                        case .failure(let error):
                        if let statusCode = response.response?.statusCode {
                            self.responseMessage = "Errore \(statusCode): \(error)"
                    } else {
                        self.responseMessage = "Errore: \(error)"
                    }
                print(self.responseMessage)
                debugPrint(response)
                }
            }
        }
    }
}
