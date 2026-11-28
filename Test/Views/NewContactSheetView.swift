//
//  NewContactSheetView.swift
//  Test
//
//  Created by Oli Hinton on 21/10/2026.
//

import SwiftData
import SwiftUI

struct NewContactSheetView: View {
    
    @Query private var savedContacts: [SavedContact]
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @State private var name = ""
    @State private var username = ""
    @State private var email = ""
    @State private var phone = ""
    
    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && email.contains("@")
    }
    
    private var nextID: Int {
        (savedContacts.map(\.userID).max() ?? 1000) + 1
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("Full name", text: $name)
                    
                    TextField("Username", text: $username)
                        .textInputAutocapitalization(.never)
                }
                Section("Contact") {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                    
                    TextField("Phone", text: $phone)
                        .keyboardType(.phonePad)
                }
            }
            .navigationTitle("New Contact")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let user = User(id: nextID, name: name, username: username, email: email, phone: phone)
                        modelContext.insert(SavedContact(user: user))
                        dismiss()
                    }
                    .disabled(!canSave)
                    .accessibilityHint("Adds this person to my contacts")
                }
            }
        }
    }
}

#Preview {
    NewContactSheetView()
        .modelContainer(for: SavedContact.self, inMemory: true)
    
}
