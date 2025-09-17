//
//  API_testApp.swift
//  API test
//
//  Created by Federico Gambini on 22/07/25.
//
// In questo file stiamo prendendo questo modello
import SwiftUI

@main
struct API_testApp: App {
    @StateObject var authentication = AuthenticationViewModel() // Questa variabile ci serve per salvare l'acces token una volta che l'utente ha fatto il login. L'acces token viene visto dal backend per andare a capire se l'utente è autorizzato a fare determinate cose
    @StateObject var authenticated = Authenticated() //Authenticated() è un ObservableObject quindi ci serve per capire quando la variabile var authenticated cambia di valore
    @StateObject var userVM = UserViewModel()
    var body: some Scene {
        WindowGroup { // Questo if è in grado di farci vedere una view piuttosto che un'altra sulla base del valore di authenticated
            if authenticated.authenticated {
               GuestView()
            }else{
                LoginView()
                    .environmentObject(authentication) // EnviromentObject è un oggetto accessibile da qualsiasi punto dell'applicazione 
                    .environmentObject(authenticated)
                    .environmentObject(userVM) //userVM fa riferimento a riga 14 "userVM" -> UserViewModel() = .environmentObject (noi creiamo un environmentObject con la struttura di UserViewModel())
            }
        }
    }
}
