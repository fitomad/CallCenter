//
//  DefaultPhoneCallDetailViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import Foundation

final class DefaultPhoneCallTranscriptionViewModel: PhoneCallTranscriptionViewModel, ObservableObject {
    @Published var transcription = [Transcription]()
    
    func getTranscriptionFor(phoneCall id: Int) {
        let callCenter = CallCenterLoader()

        do {
            let phoneCall = callCenter.loadPhoneCall(id)
            phoneCall.userId
            
            callCenter.
            self.transcription = try callCenter.loadTranscriptionFor(phoneCall: id)
        } catch let error {
            print(error)
        }
        
    }
}
