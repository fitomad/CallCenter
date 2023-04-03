//
//  UserDTO.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

struct UserDTO: Decodable, Identifiable {
    let id: Int
    let name: String
    let avatarId: String
    let phoneNumber: String
    
    private enum CodingKeys: String, CodingKey {
        case id
        case name
        case avatarId = "avatar"
        case phoneNumber = "phone_number"
    }
}
