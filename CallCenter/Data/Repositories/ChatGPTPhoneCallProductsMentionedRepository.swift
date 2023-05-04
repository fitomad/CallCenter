//
//  ChatGPTPhoneCallProductsMentionedRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class ChatGPTPhoneCallProductsMentionedRepository: PhoneCallProductsMentionedRepository {
    func getProductsMentioned(in phoneCall: String) async throws -> String {
        do {
            let client = try ChatGPT()
            let response = try await client.mentionedProducts(in: phoneCall)
            
            return response
        } catch ChatGPT.Failure.invalidAPIKey {
            throw CallCenterError.invalidAPIKey
        }
    }
}
