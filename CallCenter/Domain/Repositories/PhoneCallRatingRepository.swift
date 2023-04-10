//
//  PhoneCallRatingRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

protocol PhoneCallRatingRepository {
    func getRatingFor(phoneCall conversation: String) async throws -> String
}
