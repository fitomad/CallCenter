//
//  PhoneCallResume.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 30/3/23.
//

import SwiftUI
import CallCenterUI

struct PhoneCallResume: View {
    @StateObject private var viewModel = DIManager.makePhoneCallResumeDependencies()
    @EnvironmentObject private var appState: AppState
    
    @State private var loadingResume = true
    @State private var loadingSentiment = true
    @State private var loadingImprovements = true
    @State private var loadingScore = true
    @State private var loadingRating = true
    @State private var loadingProductsInterested = true
    @State private var loadingProductsMentioned = true
    
    
    var body: some View {
        ScrollView([ .vertical ], showsIndicators: false) {
            LazyVStack(alignment: .leading) {
                Response(title: "CALL_RESUME", text: $viewModel.resume, loading: $loadingResume)
                    .padding(8)
                    .onReceive(viewModel.$resume) { resumeValue in
                        if !resumeValue.isEmpty {
                            loadingResume = false
                        }
                    }
                
                Response(title: "CALL_SENTITMENT", text: $viewModel.sentiment, loading: $loadingSentiment)
                    .padding(8)
                    .onReceive(viewModel.$sentiment) { sentimentValue in
                        if !sentimentValue.isEmpty {
                            loadingSentiment = false
                        }
                    }
                
                Response(title: "CALL_IMPROVEMENTS", text: $viewModel.actionsToImprove, loading: $loadingImprovements)
                    .padding(8)
                    .onReceive(viewModel.$actionsToImprove) { improvementsValue in
                        if !improvementsValue.isEmpty {
                            loadingImprovements = false
                        }
                    }
                
                Response(title: "CALL_RATING", text: $viewModel.rating, loading: $loadingRating)
                    .padding(8)
                    .onReceive(viewModel.$rating) { ratingValue in
                        if !ratingValue.isEmpty {
                            loadingRating = false
                        }
                    }
                
                Response(title: "CALL_SCORE", text: $viewModel.score, loading: $loadingScore)
                    .padding(8)
                    .onReceive(viewModel.$score) { scoreValue in
                        if !scoreValue.isEmpty {
                            loadingScore = false
                        }
                    }
                
                Response(title: "CALL_MENTION", text: $viewModel.productsMentioned, loading: $loadingProductsMentioned)
                    .padding(8)
                    .onReceive(viewModel.$productsMentioned) { mentionedValue in
                        if !mentionedValue.isEmpty {
                            loadingProductsMentioned = false
                        }
                    }
                
                Response(title: "CALL_INTEREST", text: $viewModel.productsInterested, loading: $loadingProductsInterested)
                    .padding(8)
                    .onReceive(viewModel.$productsInterested) { interestedValue in
                        if !interestedValue.isEmpty {
                            loadingProductsInterested = false
                        }
                    }
            }
            .padding()
        }
        .alert("CALL_ERROR_MESSAGE", isPresented: $viewModel.showAlertView) {
            Button(role: .cancel) {
                viewModel.showAlertView = false
            } label: {
                Text("OK")
            }
        }
        .task {
            if let selectedPhoneCall = appState.selectedPhoneCall {
                reset()
                await viewModel.getInformationFor(phoneCall: selectedPhoneCall)
            }
        }
        .onReceive(appState.$selectedPhoneCall) { newPhoneCallSelected in
            if let newPhoneCallSelected {
                Task {
                    reset()
                    await viewModel.getInformationFor(phoneCall: newPhoneCallSelected)
                }
            }
        }
    }
    
    private func reset() {
        self.loadingResume.toggle()
        self.loadingSentiment.toggle()
        self.loadingImprovements.toggle()
        self.loadingScore.toggle()
        self.loadingRating.toggle()
        self.loadingProductsInterested.toggle()
        self.loadingProductsMentioned.toggle()
    }
}

struct PhoneCallResume_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallResume()
    }
}
