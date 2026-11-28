//
//  HomeView.swift
//  Test
//
//  Created by Oli Hinton on 21/10/2026.
//

import SwiftUI

struct HomeView: View {
    @State private var favouritesPath = NavigationPath()
    @State private var homePath = NavigationPath()
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                NavigationStack(path: $homePath) {
                    ContentView(path: $homePath)
                }
            }
            
            Tab("Favourites", systemImage: "star.fill") {
                NavigationStack(path: $favouritesPath) {
                    FavouritesView(path: $favouritesPath)
                }
            }
        }
        .tabBarMinimizeBehavior(.onScrollDown) 
    }
}

#Preview {
    HomeView()
}
