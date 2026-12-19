//
//  LoginSessionManager.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation
import Observation

@Observable
class LoginSessionManager{
    var isUserLoggedIn: Bool = false
    
    func logInUser() {
        isUserLoggedIn = true
    }
    
    func logOutUser() {
        isUserLoggedIn = false
    }
}
