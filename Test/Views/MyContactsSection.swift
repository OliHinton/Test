//
//  MyContactsSection.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftData
import SwiftUI

struct MyContactsSection: View {
    let contacts: [SavedContact]
    @Binding var path: NavigationPath
    @Namespace private var namespace

    @Environment(\.modelContext) private var modelContext

    var body: some View {
        if !contacts.isEmpty {
            Section("My Contacts") {
                ForEach(contacts) { contact in
                    ContactRowButton(user: contact.asUser, path: $path)
                }
                .onDelete { offsets in
                    for index in offsets {
                        modelContext.delete(contacts[index])
                    }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    List {
        MyContactsSection(
            contacts: [
                SavedContact(user: User(id: 1, name: "Joe Jackson", username: "JJ",
                                        email: "JoeJ@gmail.com", phone: "09876543245"))
            ],
            path: $path,
        )
    }
    .modelContainer(for: [FavouriteUser.self, SavedContact.self], inMemory: true)
}
