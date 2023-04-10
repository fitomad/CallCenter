//
//  PhoneCallScoreUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

protocol PhoneCallScoreUseCase {
    func getScoreFor(phoneCall conversation: String) async throws -> String
}
