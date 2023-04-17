//
//  PhoneCallDTO.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

struct PhoneCallDTO: Decodable, Identifiable {
    let id: Int
    let userId: Int
    let overview: String
    let createdAt: Date
    let duration: Int
    let fileId: Int
    
    private enum CodingKeys: String, CodingKey {
        case id
        case userId = "user-id"
        case overview
        case createdAt = "created-at"
        case duration
        case fileId = "call-file-id"
    }
}
