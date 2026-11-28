//
//  UserServiceProtocol.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import Foundation

protocol UsersServiceProtocol {
    func fetchUsers() async throws -> [User]
}
