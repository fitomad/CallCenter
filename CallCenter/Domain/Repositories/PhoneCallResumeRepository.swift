//
//  PhoneCallResumeRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation

protocol PhoneCallResumeRepository {
    func getResumeFrom(phoneCall conversation: String) async throws -> String
}
