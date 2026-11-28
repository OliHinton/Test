//
//  LoadingContactsView.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftUI

struct LoadingContactsView: View {
    var body: some View {
        List(User.mockUsers) { user in
            UserRow(user: user)
        }
        .redacted(reason: .placeholder)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Loading contacts")
    }
}

#Preview {
    LoadingContactsView()
}
