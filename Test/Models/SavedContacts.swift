//
//  SavedContacts.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import Foundation
import SwiftData

@Model
final class SavedContact {
    @Attribute(.unique) var userID: Int
    var name: String
    var username: String
    var email: String
    var phone: String

    init(user: User) {
        self.userID = user.id
        self.name = user.name
        self.username = user.username
        self.email = user.email
        self.phone = user.phone
    }

    var asUser: User {
        User(id: userID, name: name, username: username, email: email, phone: phone)
    }
}
