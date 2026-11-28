//
//  FavouritesView.swift
//  Test
//
//  Created by Oli Hinton on 21/10/2026.
//

import SwiftData
import SwiftUI

struct FavouritesView: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \FavouriteUser.name) private var favourites: [FavouriteUser]
    
    @Binding var path: NavigationPath
    
    var body: some View {
        List {
            ForEach(favourites) { favourite in
                Button {
                    path.append(favourite.asUser)
                } label: {
                    UserRow(user: favourite.asUser)
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens contact details")
            }
            .onDelete { offsets in
                for index in offsets {
                    modelContext.delete(favourites[index])
                }
            }
        }
        .overlay {
            if favourites.isEmpty {
                ContentUnavailableView("No Favourites Yet", systemImage: "star", description: Text("tap the star on a contact to add them here"))
            }
        }
        .navigationTitle("Favourites")
        .navigationDestination(for: User.self) { user in
            UsersDetailedView(user: user)
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    FavouritesView(path: $path)
        .modelContainer(for: FavouriteUser.self, inMemory: true)
}
