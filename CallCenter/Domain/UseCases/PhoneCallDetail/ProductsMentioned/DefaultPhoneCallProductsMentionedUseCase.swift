//
//  DefaultPhoneCallProductsMentionedUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class DefaultPhoneCallProductsMentionedUseCase: PhoneCallProductsMentionedUseCase {
    private let repository: PhoneCallProductsMentionedRepository
    
    init(repository: PhoneCallProductsMentionedRepository) {
        self.repository = repository
    }
    
    func getProductsMentioned(in phoneCall: String) async throws -> String {
        return try await self.repository.getProductsMentioned(in: phoneCall)
    }
}
