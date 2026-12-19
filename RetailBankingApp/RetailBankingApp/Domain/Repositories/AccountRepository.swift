//
//  AccountRepository.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

protocol AccountRepository {
    func getAccounts() -> [Account]
}
