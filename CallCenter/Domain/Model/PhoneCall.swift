//
//  PhoneCall.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

struct PhoneCall: Identifiable {
    let id: Int
    let userId: Int
    let overview: String
    let createdAt: Date
    let duration: Duration
}
