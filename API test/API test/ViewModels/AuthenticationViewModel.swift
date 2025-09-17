//
//  Authentication.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 10/04/25.
//
// Quì ci salviamo per la prima volta il nostro accessToken
import Foundation
import Alamofire
import SwiftKeychainWrapper

struct Credentials: Codable {
    var username: String = ""
    var password: String = ""
}

struct AuthData: Decodable { // decodifica il json in AuthData
    var refresh: String // guarda esempi sotto
    var access: String
}

struct Response: Decodable {
    var authdata: AuthData
}
/*{
    "refresh": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTc1NDc1OTI1NCwiaWF0IjoxNzU0MTU0NDU0LCJqdGkiOiIzNzBlMmI5MWE3ZWQ0YzQ2ODNjYWYzZTgyYTQzMjExMCIsInVzZXJfaWQiOiJlMjcyY2EzNi0wZTA0LTQwOWQtOGZlOS0yNmI1YmNiNjk2ODYifQ.VLHeL1OI8vICmxVXeUKEh6_Q0UKTN0praJYZBCc5Gw0",
    "access": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU0MjQwODU0LCJpYXQiOjE3NTQxNTQ0NTQsImp0aSI6IjM5M2JkZTU4NjA2NDQyNGY4MjU1ZTNlOGMyMjI2MjQxIiwidXNlcl9pZCI6ImUyNzJjYTM2LTBlMDQtNDA5ZC04ZmU5LTI2YjViY2I2OTY4NiJ9.oudxoybCzwlh3S69bD7JG9iMBQDFVXQCcuAcd_EhPH4"
}*/

class AuthenticationViewModel: ObservableObject {
    @Published var credentials = Credentials() // istanziamo la struct credentials
    @Published var authData: AuthData? // istanziamo la struct authData
    
    private var headers: HTTPHeaders = [ //questa variabile headers è un dato di tipo HTTPHeaders, ovvero le informazioni di trasferimento dei dati ()
        "Accept": "Application/json"
    ]
    
    private var loginURL = Environment.baseURL + "/user/login"
    
    // è una variabile codizionale e cambia in base alla condizione
    var loginDisabled: Bool {
        credentials.username.isEmpty || credentials.password.isEmpty
    }
    
    // Login con @escaping, butta fuori un valore da gestire nella vista in questo caso true o false
    func login(completion: @escaping (Bool) -> Void) { // Quando richiamiamo la funzione di login nel punto in cui è stata richiamata viene restituita la variabile completion nel nostro caso dentro LoginView
        /**
         Chiamata API per LOGIN
         */
        AF.request(loginURL, method: .post, parameters: credentials, headers: self.headers)
            /*.responseDecodable(of: Response.self) { response in // da 46(.responseDecodable(of: -> metodo di Alamofire usato per decodificare la risposta json in un oggetto swift, nel nostro caso authData) a 51 avviene la conversiona da json a swift
                guard let authData = response.value else { // response.value è il valore della risposta che ci ha dato il nostro database in json
                    completion(false)
                    return
                }
                self.response = authData // Riempiamo l'istanza creata sopra in 27 AuthData con gli elementi convertiti che stavano nel json
                completion(true)
                print("response quì:",self.response) // print dei due token sul terminale -> "refresh":.. e "access":..
                //KeychainWrapper.standard.set(self.response?.access ?? "", forKey: "accessToken") // in questa riga recuperiamo il token che ci siamo salvati in riga 52 e lo salviamo con il nome "accessToken" Quì lo SALVIAMO!
            }*/
            .responseDecodable(of: AuthData.self) { response in
                switch response.result {
                case .success(let authData):
                    self.authData = authData
                    KeychainWrapper.standard.set(self.authData?.access ?? "", forKey: "accessToken")
                    completion(true)
                    print("response qui:", self.authData?.access)
                case .failure(let error):
                    print("Decoding error:", error)
                    completion(false)
                }
            }
    }
}
