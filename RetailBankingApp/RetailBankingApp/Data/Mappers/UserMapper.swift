//
//  UserMapper.swift
//  RetailBankingApp
//
//  Created by Kathika Suresh on 19/12/26.
//

import Foundation

struct UserMapper {
    static func map(_ dto: UserDTO) -> User {
        User(id: dto.id, name: dto.name, username: dto.username, email: dto.email)
    }
}
