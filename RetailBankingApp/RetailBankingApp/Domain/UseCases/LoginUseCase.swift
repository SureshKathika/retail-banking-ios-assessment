//
//  LoginUseCase.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct LoginUseCase {
    
    func login(username: String, password: String) throws {
        
        let trimmedUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmedUsername.isEmpty || password.isEmpty {
            throw LoginError.emptyFields
        }
        
        if trimmedUsername == "testuser" && password == "Password123" {
            return
        }
        
        throw LoginError.invalidCredentials
    }
}
