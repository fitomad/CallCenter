//
//  PhoneCallRatingUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

protocol PhoneCallRatingUseCase {
    func getRatingFor(phoneCall conversation: String) async throws -> String
}
