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
    let fileId: Int
    
    var formattedCreatedAtDate: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .short
        
        return dateFormatter.string(from: self.createdAt)
    }
    
    var formattedDuration: String {
        return self.duration.formatted()
    }
}
