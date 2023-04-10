//
//  PhoneCallResume.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 30/3/23.
//

import SwiftUI
import CallCenterUI

struct PhoneCallResume: View {
    @ObservedObject private var viewModel = DIManager.makePhoneCallResumeDependencies()
    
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
                Response(title: "Phone Call Resume", text: $viewModel.resume, loading: $loadingResume)
                    .padding(8)
                    .onReceive(viewModel.$resume) { resumeValue in
                        if !resumeValue.isEmpty {
                            loadingResume = false
                        }
                    }
                
                Response(title: "Análisis de sentimiento", text: $viewModel.sentiment, loading: $loadingSentiment)
                    .padding(8)
                    .onReceive(viewModel.$sentiment) { sentimentValue in
                        if !sentimentValue.isEmpty {
                            loadingSentiment = false
                        }
                    }
                
                Response(title: "Acciones para mejorar", text: $viewModel.actionsToImprove, loading: $loadingImprovements)
                    .padding(8)
                    .onReceive(viewModel.$actionsToImprove) { improvementsValue in
                        if !improvementsValue.isEmpty {
                            loadingImprovements = false
                        }
                    }
                
                Response(title: "Calificación de la llamada", text: $viewModel.rating, loading: $loadingRating)
                    .padding(8)
                    .onReceive(viewModel.$rating) { ratingValue in
                        if !ratingValue.isEmpty {
                            loadingRating = false
                        }
                    }
                
                Response(title: "Puntuación de la llamada", text: $viewModel.score, loading: $loadingScore)
                    .padding(8)
                    .onReceive(viewModel.$score) { scoreValue in
                        if !scoreValue.isEmpty {
                            loadingScore = false
                        }
                    }
                
                Response(title: "Productos mencionados", text: $viewModel.productsMentioned, loading: $loadingProductsMentioned)
                    .padding(8)
                    .onReceive(viewModel.$productsMentioned) { mentionedValue in
                        if !mentionedValue.isEmpty {
                            loadingProductsMentioned = false
                        }
                    }
                
                Response(title: "Productos interesado", text: $viewModel.productsInterested, loading: $loadingProductsInterested)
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
            await viewModel.getInformationFor(phoneCall: 2)
        }
    }
}

struct PhoneCallResume_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallResume()
    }
}
