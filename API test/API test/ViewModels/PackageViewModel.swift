import Foundation
import Alamofire
import SwiftKeychainWrapper

class PackageViewModel: ObservableObject{
    @Published var packagesList: [PackageModel] = []
    @Published var responseMessage: String = ""
    let user = UserViewModel.shared.user
    
    private var url = Environment.baseURL + "/api/packages/"
    
    private var headers: HTTPHeaders? {
            guard let token = KeychainWrapper.standard.string(forKey: "accessToken") else {
                print("❌ Token non trovato")
                return nil
            }
            return [
                "Authorization": "Bearer \(token)",
                "Accept": "application/json",
                "Content-Type": "application/json"
            ]
        }
    static let dateFormatter: DateFormatter = { // Converte la stringa che è in formato "yyyy-MM-dd" in date
                let formatter = DateFormatter()
                formatter.dateFormat = "yyyy-MM-dd"
                formatter.locale = Locale(identifier: "en_US_POSIX")
                formatter.timeZone = TimeZone(secondsFromGMT: 0)
                return formatter
            }()
    
    func registerPackage(parameters: PackageModel){ //questo metodo ci permette di mandare packages al database per salvarlo
        guard let headers = headers else { return } //Con questa riga, gli headers (12-20) li portiamo i questa funzione
        
        // Il json prende solo dati di tipologia Stringa, Booleana, null, numerica, oggetti e array!! -> Date non è una tipologia di dato che json prende -> Quindi dobbiamo tradurlo in una di quelle tipologie elencate sopra, nel nostro caso lo convertiamo in una Stringa! da 22 a 25
        let encoder = JSONEncoder()  //da 22 a 25 andiamo a trattare la variabile di tipologia data
        let formatter = DateFormatter() //DateFormatter() si occupa di tradure un dato di tipologia data ed è una classe propria di Foundation (Framework principale di aple)
        formatter.dateFormat = "yyyy-MM-dd" // 👈 come si aspetta Django
        encoder.dateEncodingStrategy = .formatted(formatter)
        
        
      
        AF.request(
            url,
            method: .post,
            parameters: parameters,
            encoder: JSONParameterEncoder(encoder: encoder),
            headers: headers
        )
        .validate()
        .responseString { response in
            DispatchQueue.main.async {
                switch response.result {
                case .success(let responseString):
                    self.responseMessage = "Registrazione riuscita:\n\(responseString)"
                    print(self.responseMessage)

                case .failure(let error):
                    if let statusCode = response.response?.statusCode {
                        // Provo a leggere il body dell'errore
                        if let data = response.data,
                           let serverError = String(data: data, encoding: .utf8) {
                            self.responseMessage = "Errore \(statusCode): \(serverError)"
                        } else {
                            self.responseMessage = "Errore \(statusCode): \(error.localizedDescription)"
                        }
                        print(self.responseMessage)
                    } else {
                        self.responseMessage = "Errore: \(error.localizedDescription)"
                        print(self.responseMessage)
                    }
                }
            }
        }
    }
    func getAllPackages() { // Funzione per visionare tutti i pacchetti che l'utente ha visionato
        guard let headers = headers else { return }
        let decoder = JSONDecoder()
                decoder.dateDecodingStrategy = .formatted(Self.dateFormatter)  // usa il formatter statico, stiamo richiamando il formatter che abbiamo
        AF.request(url,  // CHiamata Alamofire
                           method: .get,
                           headers: headers)
                .validate()
                .responseDecodable(of: [PackageModel].self, decoder: decoder) { response in
                    switch response.result {
                    case .success(let packages):
                        print(" Pacchetti ricevuti:", packages)
                        self.packagesList = packages // Ci salviamo il risultato della chiamata api in packagesList
                    case .failure(let error):
                        print(" Errore GET:", error)
                    }
                }
        
    }
    
}
