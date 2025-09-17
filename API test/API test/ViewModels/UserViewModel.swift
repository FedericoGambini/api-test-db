//
//  UserViewModel.swift
//  API test
//
//  Created by Federico Gambini on 03/08/25.
//

import Foundation
import Alamofire

struct UserResponse: Decodable {
    var usermodel: UserModel
}

class UserViewModel: ObservableObject{
    
    static let shared = UserViewModel()
        
        @Published var user: UserModel? { //questo "@Published var user:" è il nostro utente quindi nome, cognome e anche id
            didSet {
                self.updateOnBoardingFlag()
            }
        }
        
        private var headers: HTTPHeaders = [
            "Accept": "Application/json"
        ]
        
        private var userDetailURL = Environment.baseURL + "/user/get-current"
        
        @Published var onBoarding: Bool = false
        
        func retrieveUserData(token: String, completion: @escaping(Bool) -> Void) {
            headers.add(name: "Authorization", value: "Bearer \(token)")
            
            AF.request(userDetailURL, method: .get, headers: self.headers)
                .responseDecodable(of: UserModel.self) { response in
                    guard let userData = response.value else {
                        completion(false)
                        return
                    }
                    self.user = userData
                    print("userViewModel",self.user)
                    completion(true)
                }
        }
        func completeOnBoarding() {
            user?.isFirstAccess = false
            self.updateOnBoardingFlag()
            print("onboarding completato")
        }
        
        private func updateOnBoardingFlag() {
            self.onBoarding = user?.isFirstAccess ?? false
            print("onboarding flag: \(self.onBoarding)")
        }
}


