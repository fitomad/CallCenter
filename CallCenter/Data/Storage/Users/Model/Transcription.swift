//
//  Transcription.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 3/4/23.
//

import Foundation

struct Transcription: Identifiable {
    enum Interlocutor {
        case client
        case agent
    }
    
    let interlocutor: Transcription.Interlocutor
    let content: String
    
    let id = UUID().uuidString
}
