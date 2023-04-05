//
//  ChatGPTResponse.swift
//  ChatGPTExtension
//
//  Created by Adolfo Vera Blasco on 4/3/23.
//

import Foundation

public struct ChatGPTResponse: Decodable, Identifiable {
    public let id: String
    public let object: String
    public let model: String
    public let usage: ChatGPTResponse.Usage
    public let choices: [ChatGPTResponse.Choice]
}

extension ChatGPTResponse {
    public struct Usage: Decodable {
        public let promptTokenCount: Int
        public let completionTokenCount: Int
        public let totalTokens: Int
        
        private enum CodingKeys: String, CodingKey {
            case promptTokenCount = "prompt_tokens"
            case completionTokenCount = "completion_tokens"
            case totalTokens = "total_tokens"
        }
    }
    
    public struct Message: Decodable {
        public let role: String
        public let content: String
    }
    
    public struct Choice: Decodable {
        public let message: ChatGPTResponse.Message
        public let finishReason: String
        public let index: Int
        
        private enum CodingKeys: String, CodingKey {
            case message
            case finishReason = "finish_reason"
            case index
        }
    }
}
