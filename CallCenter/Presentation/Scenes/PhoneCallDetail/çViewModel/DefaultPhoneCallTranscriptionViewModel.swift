//
//  DefaultPhoneCallDetailViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import Foundation

final class DefaultPhoneCallTranscriptionViewModel: PhoneCallTranscriptionViewModel, ObservableObject {
    @Published var transcription = [Transcription]()
    private(set) var clientAvatar = ""
    
    private let useCase: PhoneCallTranscriptionUseCase
    
    init(useCase: PhoneCallTranscriptionUseCase) {
        self.useCase = useCase
    }
    
    func getTranscriptionFor(phoneCall id: Int) {
        do {
            self.transcription = try useCase.getTranscriptionFor(phoneCall: id)
        } catch let error {
            print(error)
        }
    }
    
    func getUserFor(phoneCall id: Int) {
        do {
            let user = try useCase.getClientFor(phoneCall: id)
            self.clientAvatar = user.avatarId
        } catch {
            clientAvatar = "None"
        }
    }
}
