//
//  User.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import Foundation

struct User: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
}

extension User {
    static let mockUsers = [
        User(id: 1, name: "Joe Baggins", username: "Joe", email: "Joe90@gmail.com", phone: "07809344356243"),
        User(id: 1, name: "Joe Baggins", username: "Joe", email: "Joe90@gmail.com", phone: "07809344356243"),
        User(id: 1, name: "Joe Baggins", username: "Joe", email: "Joe90@gmail.com", phone: "07809344356243"),
        User(id: 1, name: "Joe Baggins", username: "Joe", email: "Joe90@gmail.com", phone: "07809344356243"),
        User(id: 1, name: "Joe Baggins", username: "Joe", email: "Joe90@gmail.com", phone: "07809344356243")
    ]
}
