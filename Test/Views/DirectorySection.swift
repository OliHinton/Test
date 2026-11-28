//
//  DirectorySection.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftUI

struct DirectorySection: View {
    let users: [User]
    @Binding var path: NavigationPath
    @Namespace private var namespace

    var body: some View {
        Section("Directory") {
            ForEach(users) { user in
                ContactRowButton(user: user, path: $path)
            }
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    DirectorySection(users: [User(id: 1, name: "Joe Jackson", username: "JJ", email: "JoeJ@gmail.com", phone: "09876543245")], path: $path)
}
