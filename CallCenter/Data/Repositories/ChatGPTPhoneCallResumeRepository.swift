//
//  ChatGPTPhoneCallResumeRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation

final class ChatGPTPhoneCallResumeRepository: PhoneCallResumeRepository {
    func getResumeFrom(phoneCall conversation: String) async throws -> String {
        do {
            let client = try ChatGPT()
            let response = try await client.resume(phoneCall: conversation)
            
            return response
        } catch ChatGPT.Failure.invalidAPIKey {
            throw CallCenterError.invalidAPIKey
        }
    }
}
