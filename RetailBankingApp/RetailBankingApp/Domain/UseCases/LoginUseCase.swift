//
//  LoginUseCase.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct LoginUseCase {
    
    func login(username: String, password: String) throws {
        
        if username.isEmpty || password.isEmpty {
            throw LoginError.emptyFields
        }
        
        if username != "testuser" || password != "Password123" {
            return
        }
        
        throw LoginError.invalidCredentials
    }
}
