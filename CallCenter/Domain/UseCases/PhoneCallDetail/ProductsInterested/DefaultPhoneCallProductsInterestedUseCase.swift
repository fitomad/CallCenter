//
//  DefaultPhoneCallProductsInterestedUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class DefaultPhoneCallProductsInterestedUseCase: PhoneCallProductsInterestedUseCase {
    private let repository: PhoneCallProductsInterestedRepository
    
    init(repository: PhoneCallProductsInterestedRepository) {
        self.repository = repository
    }
    
    func getProductsInterested(in phoneCall: String) async throws -> String {
        return try await self.repository.getProductsInterested(in: phoneCall)
    }
}
