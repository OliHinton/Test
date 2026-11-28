//
//  ContactRowButton.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftUI

struct ContactRowButton: View {
    let user: User
    @Binding var path: NavigationPath
    @Namespace private var namespace
    
    var body: some View {
        Button {
            path.append(user)
        } label: {
            UserRow(user: user)
        }
        .buttonStyle(.plain)
        .matchedTransitionSource(id: user.id, in: namespace)
        .accessibilityHint("Opens contact details")
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    ContactRowButton(user: User(id: 1, name: "Joe Jackson", username: "JJ",
                            email: "JoeJ@gmail.com", phone: "09876543245"),
    path: $path)
}
