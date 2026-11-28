//
//  UserRow.swift
//  Test
//
//  Created by Oli Hinton on 28/10/2026.
//

import SwiftUI

struct UserRow: View {
    let user: User

    var body: some View {
        let initials = user.name
            .split(separator: " ")
            .prefix(2)
            .compactMap(\.first)
            .map(String.init)
            .joined()

        let colors: [Color] = [.blue, .green, .orange, .purple, .pink, .teal, .indigo]
        
        let avatarColor = colors[user.id % colors.count]

        HStack(spacing: 12) {
            Text(initials)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .background(avatarColor.gradient, in: .circle)

            VStack(alignment: .leading, spacing: 2) {
                Text(user.name)
                    .font(.body.weight(.semibold))

                Text(user.email)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(user.name)
        .accessibilityValue(user.email)
    }
}

#Preview {
    UserRow(user: User(id: 1, name: "Roger Federer", username: "Fedz", email: "RF@gmail.com", phone: "0897652366"))
}
