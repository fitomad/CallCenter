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
    
    private let useCase: PhoneCallResumeUseCase
    
    init(useCase: PhoneCallResumeUseCase) {
        self.useCase = useCase
    }
    
    func getResumeFrom(phoneCall id: Int) async {
        let callCenter = CallCenterLoader()
        
        do {
            let text = try callCenter.loadTextFor(phoneCall: id)
            self.resume = try await self.useCase.resumePhoneCall(text)
        } catch let error {
            self.resume = "🚨"
        }
    }
}
