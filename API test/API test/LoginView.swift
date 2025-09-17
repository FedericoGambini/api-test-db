//
//  ContentView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 10/04/25.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authentication: AuthenticationViewModel  // AuthenticationViewModel è un ViewModel che si occupa della parte di comunicazione Api con il database per il login dell'utente -> vedi file AuthenticationViewModel 
    @EnvironmentObject var authenticated: Authenticated
    @EnvironmentObject var userVM: UserViewModel
    @State private var showAllert: Bool = false
    @State private var showPassword: Bool = true   //questa è la variabile per lo showPassword booleana perchè se è vera fa vedere la pw se è falsa no
    
    var body: some View {
            
        VStack(spacing: 64) {
            Image("CXLogo_White_Green")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 200)
            
            
            VStack {
                TextField("Username", text: $authentication.credentials.username) //Di AuthenticationViewModel prendiamo la variabile credentials e della ariabile credentials prendiamo la variabile username stessa cosa sotto in riga 48 con Password
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                   // .modifier(TextFieldModifier(roundedCorner: 12))
                
                    .padding(.bottom, 24)
                    .colorInvert()
                
                ZStack(alignment: .trailing) {
                    Group {
                        /*if showPassword {
                            SecureField("Password", text: $authentication.credentials.password)  //questo if/else gestisce la questione della variabile showPassword
                                .autocapitalization(.none)
                                .disableAutocorrection(true)
                        } else {*/
                            TextField("Password", text: $authentication.credentials.password)
                                .autocapitalization(.none)
                                .disableAutocorrection(true)
                        
                    }
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .colorInvert()

                    Button(action: {
                        showPassword.toggle()  //questo bottone richiama la vriabile showPassword e il .toggle() dice che al cliccare, cambia true e false della variabile booleana
                    }) {
                        Image(showPassword ? "Hide" : "Show")  // immagini del bottone che rappresenta la variabile showPassword
                            .foregroundColor(.gray)
                    }
                    .padding(.bottom, 16)
                }// .modifier(TextFieldModifier(roundedCorner: 12))
            }
            .padding(.bottom, 24)
            
            Button(action: { // quando l'utente clicca, viene richiamato il metodo login 
                authentication.login { completion in // completion è una variabile booleana restituita dal metodo login di authenticationViewmodel
                    print("autenticazione riuscita")
                    if (completion) { // se questa variabile è vera allora continua
                        print("completion true")
                        if let token = authentication.authData?.access { // recuperiamo authentication.authData?.access (il nostro access token) e gli assegniamo il nome token
                            print("token presente:", token)
                            userVM.retrieveUserData(token: token ?? "") {success in //retrieveUserData è il metodo di userVM al cui noi passiamoil token d'accesso per recuperare i dati dell'utente
                                print(success, "RetrieveUserData riuscito")
                                authenticated.authenticated = true
                            }
                        }
                    }else{ // se questa variabile è falsa allora fermati
                        showAllert = true
                    }
                        
                       /* userVM.retrieveUserData(token: token) {
                            success in
                            if (success) {
                                authenticated.isAuthenticated = isAuth
                            }
                        }*/
                        
                }
            }, label:{ Text("LOGIN")})
            .buttonStyle(PrimaryButton())/*label: {
                Text("LOGIN")
                    .frame( maxWidth: .infinity, maxHeight: 40)
                    .foregroundColor(.white)
                    .background(Color(hex:"#58BBA2"))
                    .cornerRadius(30)
                    .fontWeight(.medium)
                    
            })*/
        }
        //.padding(.horizontal, 40)
        .frame(maxWidth: 263, maxHeight: .infinity)  // questa parte viene richiamata da "LoginView()" per replicarla in questa schermata
        .modifier(BackgroundOnBoarding()) // il modifier va a modificare lo stile di una vista già esistente
            
        
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthenticationViewModel())
        //.environmentObject(UserData())
}

