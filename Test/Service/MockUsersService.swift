//
//  MockUserService.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import Foundation

struct MockUsersService: UsersServiceProtocol {
    var shouldFail = false
    
    func fetchUsers() async throws -> [User] {
        if shouldFail {
            throw ApiError.networkError(URLError(.notConnectedToInternet))
        }
        return User.mockUsers
    }
}
