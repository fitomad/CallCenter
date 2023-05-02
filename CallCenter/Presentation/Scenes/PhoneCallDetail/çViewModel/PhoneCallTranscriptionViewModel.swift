//
//  PhoneCallTranscriptionViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import Foundation

protocol PhoneCallTranscriptionViewModelInput {
    func getTranscriptionFor(phoneCall id: Int)
    func getUserFor(phoneCall id: Int)
}

protocol PhoneCallTranscriptionViewModelOutput {
    var transcription: [Transcription] { get }
}

typealias PhoneCallTranscriptionViewModel = PhoneCallTranscriptionViewModelInput & PhoneCallTranscriptionViewModelOutput
