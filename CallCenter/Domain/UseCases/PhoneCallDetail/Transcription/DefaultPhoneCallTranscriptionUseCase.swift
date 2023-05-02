//
//  DefaultPhoneCallTranscriptionUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/5/23.
//

import Foundation

final class DefaultPhoneCallTranscriptionUseCase: PhoneCallTranscriptionUseCase {
    private let callCenter = CallCenterLoader()
    private let userRepository: UserRepository
    
    init(userRepository: UserRepository) {
        self.userRepository = userRepository
    }
    
    func getTranscriptionFor(phoneCall id: Int) throws -> [Transcription] {
        let transcription = try callCenter.loadTranscriptionFor(phoneCall: id)
        
        return transcription
    }
    
    func getClientFor(phoneCall id: Int) throws -> User {
        let user = try self.userRepository.getUser(id: id)
        
        return user
    }
    
    
}
