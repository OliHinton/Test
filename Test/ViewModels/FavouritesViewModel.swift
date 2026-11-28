//
//  FavouritesViewModel.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftData
import Foundation

@MainActor
@Observable
class FavouritesViewModel {
    private(set) var favourites: [FavouriteUser] = []
    
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchFavourites()
    }
    
    func toggleFavourites(_ user: User) {
        if let existing = favourites.first(where: { $0.userId == user.id }) {
            modelContext.delete(existing)
        } else {
            modelContext.insert(FavouriteUser(user: user))
        }
        fetchFavourites()
    }
    
    func isFavourite(_ user: User) -> Bool {
        favourites.contains { $0.userId == user.id }
    }
    
    func fetchFavourites() {
        let descriptor = FetchDescriptor<FavouriteUser>(
            sortBy: [SortDescriptor(\.name)]
        )
        
        favourites = (try? modelContext.fetch(descriptor)) ?? []
    }
    
    func removeFavourites(id: Int) {
        if let existing = favourites.firstIndex(where: { $0.userId == id }) {
            modelContext.delete(favourites[existing])
            fetchFavourites()
        }
            
    }
}
