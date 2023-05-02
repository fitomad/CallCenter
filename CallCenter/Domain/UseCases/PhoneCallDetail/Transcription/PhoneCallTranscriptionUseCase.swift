//
//  PhoneCallTranscriptionUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/5/23.
//

import Foundation

protocol PhoneCallTranscriptionUseCase {
    func getTranscriptionFor(phoneCall id: Int) throws -> [Transcription]
    func getClientFor(phoneCall id: Int) throws -> User
}
