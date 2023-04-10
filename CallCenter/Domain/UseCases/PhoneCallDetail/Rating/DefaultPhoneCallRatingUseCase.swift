//
//  DefaultPhoneCallRatingUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class DefaultPhoneCallRatingUseCase: PhoneCallRatingUseCase {
    private let repository: PhoneCallRatingRepository
    
    init(repository: PhoneCallRatingRepository) {
        self.repository = repository
    }
    
    func getRatingFor(phoneCall conversation: String) async throws -> String {
        return try await self.repository.getRatingFor(phoneCall: conversation)
    }
}
