//
//  FetchAccountsUseCase.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct FetchAccountsUseCase {
    private let repository: AccountRepository
    
    init(repository: AccountRepository) {
        self.repository = repository
    }
    
    func fetchAccounts() -> [Account] {
        repository.getAccounts()
    }
}
