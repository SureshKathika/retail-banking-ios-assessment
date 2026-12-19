//
//  UserRepository.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

protocol UserRepository {
    func getUser() async throws -> User
}
