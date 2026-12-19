//
//  Account.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

enum AccountType: String {
    case currentAccount = "Current Account"
    case savingsAccount = "Savings Account"
    case creditCard = "Credit Card"
}

struct Account: Identifiable {
    let id: String
    let accountType: AccountType
    let maskedNumber: String
    let balance: Decimal
}
