//
//  AppContainer.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct AppContainer {
    let loginUseCase: LoginUseCase
    let fetchUserUseCase: FetchUserUseCase
    let fetchAccountsUseCase: FetchAccountsUseCase
    
    init(loginUseCase: LoginUseCase, fetchUserUseCase: FetchUserUseCase, fetchAccountsUseCase: FetchAccountsUseCase) {
        let client = URLSessionAPIClient()
        let userRepository = UserRepositoryImpl(client: client)
        let accountRepository = MockAccountRepository()
        
        self.loginUseCase = loginUseCase
        self.fetchUserUseCase = fetchUserUseCase
        self.fetchAccountsUseCase = fetchAccountsUseCase
    }
}
