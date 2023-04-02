//
//  ChatGPTPhoneCallResumeRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation

final class ChatGPTPhoneCallResumeRepository: PhoneCallResumeRepository {
    func getResumeFrom(phoneCall conversation: String) async throws {
        let client = ChatGPT()
    }
}
