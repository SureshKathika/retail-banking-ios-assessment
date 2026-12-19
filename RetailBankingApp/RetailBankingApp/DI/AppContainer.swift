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
    
    init() {
        let client = URLSessionAPIClient()
        let userRepository = UserRepositoryImpl(client: client)
        let accountRepository = MockAccountRepository()
        
        loginUseCase = LoginUseCase()
        fetchUserUseCase = FetchUserUseCase(userRepository: userRepository)
        fetchAccountsUseCase = FetchAccountsUseCase(repository: accountRepository)
    }
}
