//
//  ChatGPTRequest.swift
//  ChatGPTExtension
//
//  Created by Adolfo Vera Blasco on 4/3/23.
//

import Foundation

struct ChatGPTRequest: Encodable {
    let model = Constants.modelChatpGPT
    let messages: [ChatGPTRequest.Message]
    
    init(ask prompt: String, as role: ChatGPTRequest.Role = .user, inConversation messages: [ChatGPTRequest.Message] = []) {
        let message = ChatGPTRequest.Message(role: role.description,
                                             content: prompt)
        
        self.messages = [
            message
        ]
    }
}

extension ChatGPTRequest {
    enum Role: CustomStringConvertible {
        case assistant
        case user
        case system
        
        var description: String {
            switch self {
                case .assistant:
                    return Constants.roleAssistant
                case .user:
                    return Constants.roleUser
                case .system:
                    return Constants.roleSystem
            }
        }
    }
    
    struct Message: Encodable {
        let role: String
        let content: String
    }
}
