//
//  LoginViewModel.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation
import Observation

@Observable
final class LoginViewModel {
    
    var username: String = ""
    var password: String = ""
    var errorMsg: String?
    
    private let loginUseCase: LoginUseCase
    private let session: LoginSessionManager
    
    init(loginUseCase: LoginUseCase, session: LoginSessionManager) {
        self.loginUseCase = loginUseCase
        self.session = session
    }
    
    func login() {
        do {
            try loginUseCase.login(username: username, password: password)
            errorMsg = nil
            password = ""
            session.logInUser()
        } catch LoginError.emptyFields {
            errorMsg = "Please enter username and password"
        } catch LoginError.invalidCredentials {
            errorMsg = "Invalid username or password"
        } catch {
            errorMsg = "An unknown error occurred"
        }
    }
}
