//
//  DefaultPhoneCallTranscriptionUseCase.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/5/23.
//

import Foundation
import NaturalLanguage

final class DefaultPhoneCallTranscriptionUseCase: PhoneCallTranscriptionUseCase {
    private let callCenter = CallCenterLoader()
    private let userRepository: UserRepository
    
    private let tagger = NLTagger(tagSchemes: [.nameType])
    
    init(userRepository: UserRepository) {
        self.userRepository = userRepository
    }
    
    func getTranscriptionFor(phoneCall id: Int) throws -> [Transcription] {
        let transcriptions = try callCenter.loadTranscriptionFor(phoneCall: id)
        
        for var transciption in transcriptions {
            if let tags = performAnalysisFor(text: transciption.content) {
                transciption.analysis = Transcription.Analysis(entities: tags)
            }
        }
        
        return transcriptions
    }
    
    func getClientFor(phoneCall id: Int) throws -> User {
        let user = try self.userRepository.getUser(id: id)
        
        return user
    }
    
    private func performAnalysisFor(text: String) -> [String]? {
        tagger.string = text

        let options: NLTagger.Options = [.omitPunctuation, .omitWhitespace, .joinNames]
        let tags: [NLTag] = [.personalName, .placeName, .organizationName]

        var results = tagger.tags(in: text.startIndex..<text.endIndex, unit: .word, scheme: .nameType, options: options)
        results = results.filter { tags.contains($0.0!) }
        
        var foundedTags: [String]? = nil
        
        if !results.isEmpty {
            foundedTags = [String]()
            
            for result in results {
                let foundedTag = String(text[result.1])
                foundedTags?.append(foundedTag)
            }
        }
        
        return foundedTags
    }
}
