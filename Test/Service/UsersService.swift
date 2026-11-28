//
//  UsersService.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import Foundation

struct UsersService: UsersServiceProtocol {
    static let shared = UsersService()
    
    func fetchUsers() async throws -> [User] {
        
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else { throw ApiError.invalidUrl }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else { throw ApiError.httpStatus(statusCode: 0) }
        
        switch httpResponse.statusCode {
        case 200:
            break
            
        case 401:
            throw ApiError.unauthorized
            
        case let code:
            throw ApiError.httpStatus(statusCode: code)
        }
        
        do {
            
            let users = try JSONDecoder().decode([User].self, from: data)
            
            guard !users.isEmpty else { throw ApiError.noResults}
            
            return users
            
        } catch let decodingError as DecodingError{
            
            throw ApiError.decodingFailed(decodingError)
            
        } catch let error as URLError {
            
            throw ApiError.networkError(error)
        }
    }
}
