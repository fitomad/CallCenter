//
//  PhoneCallProductsInterestedRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

protocol PhoneCallProductsInterestedRepository {
    func getProductsInterested(in phoneCall: String) async throws -> String
}
