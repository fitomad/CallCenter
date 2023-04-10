//
//  DefaultPhoneCallImprovementUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class DefaultPhoneCallImprovementUseCase: PhoneCallImprovementUseCase {
    private let repository: PhoneCallImprovementRepository
    
    init(repository: PhoneCallImprovementRepository) {
        self.repository = repository
    }
    
    func getImprovementsFor(phoneCall conversation: String) async throws -> String {
        return try await self.repository.getImprovementsFor(phoneCall: conversation)
    }
}
