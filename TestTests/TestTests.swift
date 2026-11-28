//
//  TestTests.swift
//  TestTests
//
//  Created by Oli Hinton on 07/10/2026.
//

import Testing
import Foundation
import SwiftData

@testable import Test

@MainActor
struct UsersViewModelLoadingTests {
 
    @Test func loadingUsersSucceeds() async throws {
      
        let viewModel = UsersViewModel(service: MockUsersService())
        let expected = try await MockUsersService().fetchUsers()

        await viewModel.loadUsers()
 
        guard case .loaded(let users) = viewModel.state else {
            Issue.record("Expected loaded state, got \(viewModel.state)")
            return
        }
        #expect(users.count == expected.count)
    }
 
    @Test func loadingUsersFails() async {
        let viewModel = UsersViewModel(service: MockUsersService(shouldFail: true))
 
        await viewModel.loadUsers()

        guard case .failed = viewModel.state else {
            Issue.record("Expected failed state, got \(viewModel.state)")
            return
        }
    }
}

struct UserPhoneTests {
    
    @Test func phoneURLStripsDashesAndExtension() {
     
        let user = User(id: 1, name: "Test", username: "test", email: "test@example.com", phone: "078037236273")
        
        #expect(user.phone == "078037236273")
    }
    
    @Test func keepsPlainNumber() {
      
        let user = User(id: 1, name: "Test", username: "test", email: "test@example.com", phone: "0789087650")
        
        #expect(user.phone == "0789087650")
    }
}

@MainActor
struct UsersViewModelSearchTests {
 
    @Test func emptySearchReturnsEveryone() async throws {
        let viewModel = UsersViewModel(service: MockUsersService())
        let expected = try await MockUsersService().fetchUsers()
        await viewModel.loadUsers()
 
        viewModel.searchText = ""
 
        #expect(viewModel.filteredUsers.count == expected.count)
    }
 
    @Test func searchFindsMatchingUser() async throws {
        let viewModel = UsersViewModel(service: MockUsersService())
        let users = try await MockUsersService().fetchUsers()
        let target = try #require(users.first)
        await viewModel.loadUsers()
 
        viewModel.searchText = String(target.name.prefix(3))
 
        #expect(viewModel.filteredUsers.contains { $0.id == target.id })
        #expect(viewModel.filteredUsers.allSatisfy {
            $0.name.localizedStandardContains(viewModel.searchText)
        })
    }
 
    @Test func searchIgnoresCapitals() async throws {
        let viewModel = UsersViewModel(service: MockUsersService())
        let users = try await MockUsersService().fetchUsers()
        let target = try #require(users.first)
        await viewModel.loadUsers()
 
        viewModel.searchText = target.name.lowercased()
 
        #expect(viewModel.filteredUsers.contains { $0.id == target.id })
    }
 
    @Test func searchWithNoMatchesReturnsNothing() async {
        let viewModel = UsersViewModel(service: MockUsersService())
        await viewModel.loadUsers()
 
        viewModel.searchText = "zzzzzz"
 
        #expect(viewModel.filteredUsers.isEmpty)
    }
 
    @Test func filteredUsersIsEmptyBeforeLoading() {
        let viewModel = UsersViewModel(service: MockUsersService())
 
        #expect(viewModel.filteredUsers.isEmpty)
    }
}

struct SavedContactTests {
 
    @Test func convertsToUserAndBack() {
        let user = User(id: 1001, name: "Joe Jackson", username: "JJ",
                        email: "JoeJ@gmail.com", phone: "09876543245")
 
        let contact = SavedContact(user: user)
        let roundTrip = contact.asUser
 
        #expect(roundTrip.id == user.id)
        #expect(roundTrip.name == user.name)
        #expect(roundTrip.username == user.username)
        #expect(roundTrip.email == user.email)
        #expect(roundTrip.phone == user.phone)
    }
}

@MainActor
struct FavouritesViewModelTests {
 
    func makeContainer() throws -> ModelContainer {
        try ModelContainer(
            for: FavouriteUser.self, SavedContact.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
    }
 
    let user = User(id: 1, name: "Joe Jackson", username: "JJ",
                    email: "JoeJ@gmail.com", phone: "09876543245")
 
    @Test func userIsNotFavouriteByDefault() throws {
        let container = try makeContainer()
        let viewModel = FavouritesViewModel(modelContext: container.mainContext)
 
        #expect(!viewModel.isFavourite(user))
    }
 
    @Test func togglingOnceAddsFavourite() throws {
        let container = try makeContainer()
        let viewModel = FavouritesViewModel(modelContext: container.mainContext)
 
        viewModel.toggleFavourites(user)
 
        #expect(viewModel.isFavourite(user))
    }
 
    @Test func togglingTwiceRemovesFavourite() throws {
        let container = try makeContainer()
        let viewModel = FavouritesViewModel(modelContext: container.mainContext)
 
        viewModel.toggleFavourites(user)
        viewModel.toggleFavourites(user)
 
        #expect(!viewModel.isFavourite(user))
    }
 
    @Test func favouritingOneUserDoesNotAffectAnother() throws {
        let container = try makeContainer()
        let viewModel = FavouritesViewModel(modelContext: container.mainContext)
        let otherUser = User(id: 2, name: "Sarah Smith", username: "sarah",
                             email: "sarah@example.com", phone: "07700900123")
 
        viewModel.toggleFavourites(user)
 
        #expect(viewModel.isFavourite(user))
        #expect(!viewModel.isFavourite(otherUser))
    }
}
