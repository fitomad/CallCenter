//
//  DefaultPhoneCallSentimentUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class DefaultPhoneCallSentimentUseCase: PhoneCallSentimentUseCase {
    let repository: PhoneCallSentimentRepository
    
    init(repository: PhoneCallSentimentRepository) {
        self.repository = repository
    }
    
    func getSentimentFor(phoneCall conversation: String) async throws -> String {
        return try await self.repository.getSentimentFor(phoneCall: conversation)
    }
    
    
}
