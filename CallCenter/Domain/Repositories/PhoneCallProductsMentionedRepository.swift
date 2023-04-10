//
//  PhoneCallProductsMentionedRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

protocol PhoneCallProductsMentionedRepository {
    func getProductsMentioned(in phoneCall: String) async throws -> String
}
