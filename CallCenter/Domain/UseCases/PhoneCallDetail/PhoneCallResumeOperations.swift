//
//  PhoneCallResumeOperations.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 10/4/23.
//

import Foundation

final class PhoneCallResumeOperations {
    struct UseCase {
        let resumeUseCase: PhoneCallResumeUseCase
        let sentimentUseCase: PhoneCallSentimentUseCase
        let improvementUseCase: PhoneCallImprovementUseCase
        let ratingUseCase: PhoneCallRatingUseCase
        let scoreUseCase: PhoneCallScoreUseCase
        let productsMentionedUseCase: PhoneCallProductsMentionedUseCase
        let productsInterestedUseCase: PhoneCallProductsInterestedUseCase
    }

    private let useCases: PhoneCallResumeOperations.UseCase
    
    init(useCases: PhoneCallResumeOperations.UseCase) {
        self.useCases = useCases
    }
    
    func getResumeFrom(phoneCall id: Int) async throws -> String {
        var resume = ""
        
        do {
            let text = try getTranscriptionFrom(phoneCall: id)
            resume = try await self.useCases.resumeUseCase.resumePhoneCall(text)
        } catch let callCenterError as CallCenterError where callCenterError == .invalidAPIKey {
            throw callCenterError
        } catch let error {
            resume = "🚨 \(error.localizedDescription)"
        }
        
        return resume
    }
    
    func getSentimentFor(phoneCall id: Int) async throws -> String {
        var sentiment = ""
        
        do {
            let text = try getTranscriptionFrom(phoneCall: id)
            sentiment = try await self.useCases.sentimentUseCase.getSentimentFor(phoneCall: text)
        } catch let callCenterError as CallCenterError where callCenterError == .invalidAPIKey {
            throw callCenterError
        } catch let error {
            sentiment = "🚨 \(error.localizedDescription)"
        }
        
        return sentiment
    }
    
    func getImprovementsFor(phoneCall id: Int) async throws -> String {
        var improvements = ""
        
        do {
            let text = try getTranscriptionFrom(phoneCall: id)
            improvements = try await self.useCases.improvementUseCase.getImprovementsFor(phoneCall: text)
        } catch let callCenterError as CallCenterError where callCenterError == .invalidAPIKey {
            throw callCenterError
        } catch let error {
            improvements = "🚨 \(error.localizedDescription)"
        }
        
        return improvements
    }
    
    func getRatingFor(phoneCall id: Int) async throws -> String {
        var rating = ""
        
        do {
            let text = try getTranscriptionFrom(phoneCall: id)
            rating = try await self.useCases.ratingUseCase.getRatingFor(phoneCall: text)
        } catch let callCenterError as CallCenterError where callCenterError == .invalidAPIKey {
            throw callCenterError
        } catch let error {
            rating = "🚨 \(error.localizedDescription)"
        }
        
        return rating
    }
    
    func getScoreFor(phoneCall id: Int) async throws -> String {
        var score = ""
        
        do {
            let text = try getTranscriptionFrom(phoneCall: id)
            score = try await self.useCases.scoreUseCase.getScoreFor(phoneCall: text)
        } catch let callCenterError as CallCenterError where callCenterError == .invalidAPIKey {
            throw callCenterError
        } catch let error {
            score = "🚨 \(error.localizedDescription)"
        }
        
        return score
    }
    
    func productsMentioned(in phoneCall: Int) async throws -> String {
        var mentioned = ""
        
        do {
            let text = try getTranscriptionFrom(phoneCall: phoneCall)
            mentioned = try await self.useCases.productsMentionedUseCase.getProductsMentioned(in: text)
        } catch let callCenterError as CallCenterError where callCenterError == .invalidAPIKey {
            throw callCenterError
        } catch let error {
            mentioned = "🚨 \(error.localizedDescription)"
        }
        
        return mentioned
    }
    
    func productsInterested(in phoneCall: Int) async throws -> String {
        var mentioned = ""
        
        do {
            let text = try getTranscriptionFrom(phoneCall: phoneCall)
            mentioned = try await self.useCases.productsInterestedUseCase.getProductsInterested(in: text)
        } catch let callCenterError as CallCenterError where callCenterError == .invalidAPIKey {
            throw callCenterError
        } catch let error {
            mentioned = "🚨 \(error.localizedDescription)"
        }
        
        return mentioned
    }
    
    private func getTranscriptionFrom(phoneCall id: Int) throws -> String {
        let callCenter = CallCenterLoader()
        let text = try callCenter.loadTextFor(phoneCall: id)
        
        return text
    }
}
