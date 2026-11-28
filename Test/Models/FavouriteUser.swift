//
//  FavouriteUser.swift
//  Test
//
//  Created by Oli Hinton on 29/10/2026.
//

import SwiftData
import Foundation

@Model
class FavouriteUser {
    @Attribute(.unique) var userId: Int
    var name: String
    var username: String
    var email: String
    var phone: String
    
    init(user: User) {
        self.userId = user.id
        self.name = user.name
        self.username = user.username
        self.email = user.email
        self.phone = user.phone
    }
}

extension FavouriteUser {
    var asUser: User {
        User(id: userId, name: name, username: username, email: email, phone: phone)
    }
}
