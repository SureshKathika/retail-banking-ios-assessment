//
//  FakeUserRepo.swift
//  RetailBankingAppTests
//
//  Created by Kathika Suresh on 21/12/26.
//

import Foundation
@testable import RetailBankingApp

final class FakeUserRepo: UserRepository {
    var result: Result<User, Error>
    
    init(result: Result<User, Error> = .failure(URLError(.unknown))) {
        self.result = result
    }
    
    func getUser() async throws -> RetailBankingApp.User {
        try result.get()
    }
}
