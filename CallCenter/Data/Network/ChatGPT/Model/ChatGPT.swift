//
//  ChatGPT.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation
import OpenAI

final class ChatGPT {
    private let apiKey: String
    
    init() {
        self.apiKey = AppConfiguration.apiKeyOpenAI
    }
    
    func resume(conversation: String) async throws {
        let resumeConversationPrompt = localizedPrompt("PROMT_RESUME")
        
        let client = OpenAI(key: self.apiKey)
        let response = try await client.prompt(resumeConversationPrompt)
    }
}
