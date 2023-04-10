//
//  ChatGPTPhoneCallProductsMentionedRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class ChatGPTPhoneCallProductsMentionedRepository: PhoneCallProductsMentionedRepository {
    func getProductsMentioned(in phoneCall: String) async throws -> String {
        let client = ChatGPT()
        let response = try await client.mentionedProducts(in: phoneCall)
        
        return response
    }
}
