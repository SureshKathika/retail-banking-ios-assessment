//
//  MockAccountRepository.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct MockAccountRepository: AccountRepository {
    func getAccounts() -> [Account] {
        return [
            Account(id: "1", accountType: .currentAccount, maskedNumber: "**** 1234", balance: 1234.00),
            Account(id: "2", accountType: .savingsAccount, maskedNumber: "**** 4567", balance: 5678.00),
            Account(id: "3", accountType: .creditCard, maskedNumber: "**** 5678", balance: 9101.00)
        ]
    }
}
