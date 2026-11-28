//
//  UsersDetailedView.swift
//  Test
//
//  Created by Oli Hinton on 16/10/2026.
//

import SwiftUI

struct UsersDetailedView: View {
    let user: User
    
    @Environment(FavouritesViewModel.self) private var viewModel
    
    var isFavourite: Bool {
        viewModel.isFavourite(user)
    }
    
    var body: some View {
        List {
            Section {
                VStack(spacing: 4) {
                    
                    Text(user.name)
                        .font(.title.bold())
                    
                    Text("@\(user.username)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            }
            
            Section("Contact") {
                if let emailURL = URL(string: "mailto:\(user.email)") {
                    Link(destination: emailURL) {
                        Label(user.email, systemImage: "envelope.fill")
                    }
                } else {
                    Label(user.email, systemImage: "envelope.fill")
                }
                
                if let phoneURL = URL(string: "tel:\(user.phone.filter(\.isNumber))") {
                    Link(destination: phoneURL) {
                        Label(user.phone, systemImage: "phone.fill")
                    }
                } else {
                    Label(user.phone, systemImage: "phone.fill")
                }
            }
        }
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.toggleFavourites(user)
                } label: {
                    Image(systemName: isFavourite ? "star.fill" : "star")
                        .foregroundStyle(isFavourite ? .yellow : .primary)
                        .contentTransition(.symbolEffect(.replace))
                }
                .accessibilityLabel(isFavourite ? "Remove from favourites" : "Add to favourites")
                .symbolEffect(.bounce, value: isFavourite)
                .sensoryFeedback(.selection, trigger: isFavourite)
            }
        }
    }
}

#Preview {
    UsersDetailedView(user: User(id: 1, name: "Joe", username: "Joe.joe", email: "Joe98@gmail.com", phone: "07324984232"))
}
