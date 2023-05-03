//
//  Transcription.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 3/4/23.
//

import Foundation

final class Transcription: Identifiable {
    struct Analysis {
        var entities = [String]()
        
        var containsEntities: Bool {
            return entities.isEmpty == false
        }
    }
    
    enum Interlocutor {
        case client
        case agent
    }
    
    let interlocutor: Transcription.Interlocutor
    var analysis: Transcription.Analysis
    let content: String
    
    let id = UUID().uuidString
    
    init(interlocutor: Transcription.Interlocutor, content: String) {
        self.interlocutor = interlocutor
        self.content = content
        
        self.analysis = Transcription.Analysis()
    }
}
