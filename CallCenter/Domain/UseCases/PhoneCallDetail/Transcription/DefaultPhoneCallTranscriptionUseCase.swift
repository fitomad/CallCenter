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
        
        for transciption in transcriptions {
            if let tags = performAnalysisFor(text: transciption.content) {
                transciption.analysis.entities.append(contentsOf: tags)
            }
            
            if let detections = performDataDetection(in: transciption.content) {
                transciption.analysis.entities.append(contentsOf: detections)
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
    
    private func performDataDetection(in text: String) -> [String]? {
        let selectedTypes: NSTextCheckingResult.CheckingType = [
            .phoneNumber,
            .link
        ]
        
        var foundedData: [String]? = nil
        
        if let detector = try? NSDataDetector(types: selectedTypes.rawValue) {
            let results = detector.matches(in: text, range: NSMakeRange(0, text.count))
            
            if !results.isEmpty {
                foundedData = [String]()
            }
            
            for result in results {
                switch result.resultType {
                    case .phoneNumber:
                        if let phoneNumber = result.phoneNumber {
                            foundedData?.append(phoneNumber)
                        }
                    case .link:
                        if let detectedURL = result.url, let scheme = detectedURL.scheme {
                            var uri = detectedURL.absoluteString
                            
                            if scheme.starts(with: "mailto") {
                                uri = uri.replacingOccurrences(of: "mailto:", with: "")
                            }
                            
                            foundedData?.append(uri)
                        }
                    default:
                        print("Other relevant information of type \(result.resultType) founded")
                }
            }
        }
            
        return foundedData
    }
}
