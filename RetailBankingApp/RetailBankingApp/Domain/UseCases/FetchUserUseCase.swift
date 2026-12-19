//
//  FetchUserUseCase.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct FetchUserUseCase {
    private let userRepository: UserRepository
    
    init(userRepository: UserRepository) {
        self.userRepository = userRepository
    }
    
    func fetchUser() async throws -> User {
        try await userRepository.getUser()
    }
}
