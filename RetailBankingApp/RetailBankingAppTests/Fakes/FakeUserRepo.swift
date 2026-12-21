//
//  FakeUserRepo.swift
//  RetailBankingAppTests
//
//  Created by Kathika Suresh on 21/12/26.
//

import Foundation
@testable import RetailBankingApp

struct FakeUserRepo: UserRepository {
    var result: Result<User, Error>
    
    func getUser() async throws -> RetailBankingApp.User {
        try result.get()
    }
}
