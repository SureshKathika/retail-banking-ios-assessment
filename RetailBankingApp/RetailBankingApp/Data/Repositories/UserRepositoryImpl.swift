//
//  UserRepositoryImpl.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct UserRepositoryImpl: UserRepository {

    private let client: APIClient
    
    init(client: APIClient) {
        self.client = client
    }
    
    func getUser() async throws -> User {
        let dtos: [UserDTO] = try await client.get("https://jsonplaceholder.typicode.com/users")
        guard let userDTO = dtos.first else {
            throw NetworkError.invalidResponse
        }
            return UserMapper.map(userDTO)
        }
}

