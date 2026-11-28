//
//  LoadErrorView.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftUI

struct LoadErrorView: View {
    let error: Error
    @Environment(UsersViewModel.self) private var viewModel

    var body: some View {
        ContentUnavailableView {
            Label("Couldn't load users", systemImage: "exclamationmark.triangle")
        } description: {
            Text(error.localizedDescription)
        } actions: {
            Button("Try again") {
                Task { await viewModel.loadUsers() }
            }
            .buttonStyle(.borderedProminent)
            .accessibilityHint("Reloads your contacts")
        }
    }
}

#Preview {
    LoadErrorView(error: ApiError.invalidUrl)
}
