//
//  ContentView.swift
//  Test
//
//  Created by Oli Hinton on 07/10/2026.
//
import SwiftUI

struct ContentView: View {
    @Environment(UsersViewModel.self) private var viewModel
    @State private var createContact = false
    @Namespace private var namespace
    @Binding var path: NavigationPath

    var body: some View {
        @Bindable var viewModel = viewModel

        Group {
            switch viewModel.state {
            case .loading:
                LoadingContactsView()
            case .loaded:
                ContactsListView(path: $path)
            case .failed(let error):
                LoadErrorView(error: error)
            }
        }
        .task {
            await viewModel.loadUsers()
        }
        .refreshable {
            await viewModel.loadUsers()
        }
        .searchable(text: $viewModel.searchText, prompt: "Looking For Something...")
        .navigationTitle("Contacts")
        .navigationDestination(for: User.self) { user in
            UsersDetailedView(user: user)
                .navigationTransition(.zoom(sourceID: user.id, in: namespace))
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Add contact", systemImage: "plus") {
                    createContact = true
                }
            }
        }
        .sheet(isPresented: $createContact) {
            NewContactSheetView()
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    ContentView(path: $path)
        .environment(UsersViewModel(service: MockUsersService()))
}



