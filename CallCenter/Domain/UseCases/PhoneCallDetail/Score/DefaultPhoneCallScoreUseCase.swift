//
//  DefaultPhoneCallScoreUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class DefaultPhoneCallScoreUseCase: PhoneCallScoreUseCase {
    private let repository: PhoneCallScoreRepository
    
    init(repository: PhoneCallScoreRepository) {
        self.repository = repository
    }
    
    func getScoreFor(phoneCall conversation: String) async throws -> String {
        return try await self.repository.getScoreFor(phoneCall: conversation)
    }
}
