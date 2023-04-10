//
//  PhoneCallSentimentUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

protocol PhoneCallSentimentUseCase {
    func getSentimentFor(phoneCall conversation: String) async throws -> String
}
