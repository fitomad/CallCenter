//
//  DefaultPhoneCallResumeUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation

final class DefaultPhoneCallResumeUseCase: PhoneCallResumeUseCase {
    private let repository: PhoneCallResumeRepository
    
    init(repository: PhoneCallResumeRepository) {
        self.repository = repository
    }
    
    func resumePhoneCall(_ conversation: String) async throws -> String {
        return try await self.repository.getResumeFrom(phoneCall: conversation)
    }
}
