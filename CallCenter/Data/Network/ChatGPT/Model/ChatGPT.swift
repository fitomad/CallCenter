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
    
    func resume(phoneCall conversation: String) async throws -> String {
        let resumeConversationPrompt = localizedPrompt("PROMPT_RESUME")
        
        let client = OpenAI(key: self.apiKey)
        let response = try await client.prompt(resumeConversationPrompt)
        
        guard let choice = response.choices.first else {
            throw CallCenterError.datasource
        }
        
        return choice.message.content
    }
}
