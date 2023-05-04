//
//  DefaultPhoneCallResumeViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 7/4/23.
//

import Foundation

final class DefaultPhoneCallResumeViewModel: ObservableObject, PhoneCallResumeViewModel {
    @Published var resume = ""
    @Published var sentiment = ""
    @Published var actionsToImprove = ""
    @Published var rating = ""
    @Published var score = ""
    @Published var productsMentioned = ""
    @Published var productsInterested = ""
    
    @Published var showAlertView = false
    
    private let useCase: PhoneCallResumeOperations
    
    init(useCase: PhoneCallResumeOperations) {
        self.useCase = useCase
    }
    
    @MainActor
    func getInformationFor(phoneCall id: Int) async {
        do {
            async let resume = self.useCase.getResumeFrom(phoneCall: id)
            async let sentiment = self.useCase.getSentimentFor(phoneCall: id)
            async let improvements = self.useCase.getImprovementsFor(phoneCall: id)
            async let rating = self.useCase.getRatingFor(phoneCall: id)
            async let score = self.useCase.getScoreFor(phoneCall: id)
            async let mentioned = self.useCase.productsMentioned(in: id)
            async let interested = self.useCase.productsInterested(in: id)
            
            self.resume = try await resume
            self.sentiment = try await sentiment
            self.actionsToImprove = try await improvements
            self.rating = try await rating
            self.score = try await score
            self.productsMentioned = try await mentioned
            self.productsInterested = try await interested
        } catch CallCenterError.invalidAPIKey {
            showAlertView = true
        } catch let error {
            
        }
    }
    
    func getResumeFrom(phoneCall id: Int) async {
        do {
            self.resume = try await self.useCase.getResumeFrom(phoneCall: id)
        } catch let error {
            self.resume = "🚨 \(error.localizedDescription)"
        }
    }
}
