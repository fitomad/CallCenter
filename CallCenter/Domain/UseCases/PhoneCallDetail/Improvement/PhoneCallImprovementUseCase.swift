//
//  PhoneCallImprovementUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

protocol PhoneCallImprovementUseCase {
    func getImprovementsFor(phoneCall conversation: String) async throws -> String
}
