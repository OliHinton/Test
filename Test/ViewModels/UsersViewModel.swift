//
//  UsersViewModel.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//
import Observation
import Foundation

@MainActor
@Observable
class UsersViewModel {
    
    var users: [User] = []
    
    var searchText = ""
    
    var filteredUsers: [User] {
        guard case .loaded(let users) = state else { return [] }
        
        if searchText.isEmpty {
            return users
        }
        
        return users.filter { $0.name.localizedStandardContains(searchText)}
    }
    
    private(set) var state: LoadingState = .loading
    
    private let service: UsersServiceProtocol
 
    init(service: UsersServiceProtocol? = nil) {
        self.service = service ?? UsersService.shared
    }

    func loadUsers() async {
   
        do {
       
            users = try await service.fetchUsers()

            state = .loaded(users)
            
        } catch {
            state = .failed(error as? ApiError ?? .invalidResponse)
        }
    }
    
    func delete(_ user: User) {
        
        guard case .loaded(var users) = state else { return }
        
        users.removeAll { $0.id == user.id } 
        
        state = .loaded(users)
    }
    
    func filtered(_ contacts: [SavedContact]) -> [SavedContact] {
        if searchText.isEmpty {
            return contacts
        }
        
        return contacts.filter { $0.name.localizedStandardContains(searchText)}
    }
}
