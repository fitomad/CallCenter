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
    
    var phoneCallID: Int
    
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
        .task {
            await viewModel.getInformationFor(phoneCall: phoneCallID)
        }
    }
}

struct PhoneCallResume_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallResume(phoneCallID: 0)
    }
}
