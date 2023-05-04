//
//  ChatGPT.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation
import OpenAI

final class ChatGPT {
    enum Failure: Error {
        case invalidAPIKey
    }
    
    private let apiKey: String
    
    init() throws {
        guard let openAIKey = UserDefaults.standard.string(forKey: "APIKeyOpenAI"),
              !openAIKey.isEmpty
        else {
            throw ChatGPT.Failure.invalidAPIKey
        }
        
        self.apiKey = openAIKey
    }
    
    func resume(phoneCall conversation: String) async throws -> String {
        let resumeConversationPrompt = localizedPrompt("PROMPT_RESUME")
        let resumeConversation = "\(resumeConversationPrompt)\n\n---\(conversation)---"
        
        let result = try await self.prompt(resumeConversation)
        
        return result
    }
    
    func sentimentFor(phoneCall conversation: String) async throws -> String {
        let sentimentPrompt = localizedPrompt("PROMPT_SENTIMENT")
        let sentimentConversation = "\(sentimentPrompt)\n\n---\(conversation)---"
        
        let result = try await self.prompt(sentimentConversation)
        
        return result
    }
    
    func improvementsFor(phoneCall conversation: String) async throws -> String {
        let improvementsPrompt = localizedPrompt("PROMPT_IMPROVE")
        let improvementConversation = "\(improvementsPrompt)\n\n---\(conversation)---"
        
        let result = try await self.prompt(improvementConversation)
        
        return result
    }
    
    func ratingFor(phoneCall conversation: String) async throws -> String {
        let ratingPrompt = localizedPrompt("PROMPT_RATING")
        let rateConversation = "\(ratingPrompt)\n\n---\(conversation)---"
        
        let result = try await self.prompt(rateConversation)
        
        return result
    }
    
    func scoreFor(phoneCall conversation: String) async throws -> String {
        let scorePrompt = localizedPrompt("PROMPT_SCORE")
        let scoreConversation = "\(scorePrompt)\n\n---\(conversation)---"
        
        let result = try await self.prompt(scoreConversation)
        
        return result
    }
    
    func mentionedProducts(in conversation: String) async throws -> String {
        let mentionedProductsPrompt = localizedPrompt("PROMPT_PRODUCTS_MENTION")
        let mentionedProductsConversation = "\(mentionedProductsPrompt)\n\n---\(conversation)---"
        
        let result = try await self.prompt(mentionedProductsConversation)
        
        return result
    }
    
    func interestedProducts(in conversation: String) async throws -> String {
        let interestedProductsPrompt = localizedPrompt("PROMPT_PRODUCTS_INTEREST")
        let interestedProductsConversation = "\(interestedProductsPrompt)\n\n---\(conversation)---"
        
        let result = try await self.prompt(interestedProductsConversation)
        
        return result
    }
    
    private func prompt(_ text: String) async throws -> String {
        let client = OpenAI(key: self.apiKey)
        let response = try await client.prompt(text)
        
        guard let choice = response.choices.first else {
            throw CallCenterError.datasource
        }
        
        return choice.message.content
    }
}
