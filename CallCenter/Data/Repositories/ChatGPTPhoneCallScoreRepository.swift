//
//  ChatGPTPhoneCallScoreRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class ChatGPTPhoneCallScoreRepository: PhoneCallScoreRepository {
    func getScoreFor(phoneCall conversation: String) async throws -> String {
        do {
            let client = try ChatGPT()
            let response = try await client.scoreFor(phoneCall: conversation)
            
            return response
        } catch ChatGPT.Failure.invalidAPIKey {
            throw CallCenterError.invalidAPIKey
        }
    }
}
