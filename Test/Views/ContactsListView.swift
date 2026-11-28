//
//  ContactsListView.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftData
import SwiftUI

struct ContactsListView: View {
    @Binding var path: NavigationPath
    
    @Namespace private var namespace

    @Environment(UsersViewModel.self) private var viewModel
    @Query(sort: \SavedContact.name, animation: .default) private var savedContacts: [SavedContact]

    var body: some View {
        let contacts = viewModel.filtered(savedContacts)
        let users = viewModel.filteredUsers

        List {
            MyContactsSection(contacts: contacts, path: $path)
            DirectorySection(users: users, path: $path)
        }
        .overlay {
            if !viewModel.searchText.isEmpty && contacts.isEmpty && users.isEmpty {
                ContentUnavailableView.search(text: viewModel.searchText)
            }
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    ContactsListView(path: $path)
}
