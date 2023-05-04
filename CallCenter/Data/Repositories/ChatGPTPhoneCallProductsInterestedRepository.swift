//
//  ChatGPTPhoneCallProductsInterestedRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class ChatGPTPhoneCallProductsInterestedRepository: PhoneCallProductsInterestedRepository {
    func getProductsInterested(in phoneCall: String) async throws -> String {
        do {
            let client = try ChatGPT()
            let response = try await client.interestedProducts(in: phoneCall)
            
            return response
        } catch ChatGPT.Failure.invalidAPIKey {
            throw CallCenterError.invalidAPIKey
        }
    }
}
