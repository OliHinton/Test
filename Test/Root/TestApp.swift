//
//  TestApp.swift
//  Test
//
//  Created by Oli Hinton on 07/10/2026.
//
import SwiftData
import SwiftUI

@main
struct TestApp: App {
    let container: ModelContainer
    @State private var usersViewModel = UsersViewModel()
    @State private var favouritesViewModel: FavouritesViewModel
    
    init() {
        do {
            let container = try ModelContainer(for: FavouriteUser.self, SavedContact.self)
            self.container = container
            _favouritesViewModel = State(
                initialValue: FavouritesViewModel(modelContext: container.mainContext)
            )
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(usersViewModel)
                .environment(favouritesViewModel)
        }
        .modelContainer(for: [FavouriteUser.self, SavedContact.self])
    }
}
