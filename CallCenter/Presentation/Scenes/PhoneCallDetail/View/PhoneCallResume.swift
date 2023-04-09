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
    
    var body: some View {
        VStack(alignment: .leading) {
            Response(title: "Phone Call Resume", text: $viewModel.resume)
                .padding(8)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Response(title: "Análisis de sentimiento", text: $viewModel.sentiment)
                .padding(8)
            
            Response(title: "Acciones para mejorar", text: $viewModel.actionsToImprove)
                .padding(8)
            
            Response(title: "Calificación de la llamada", text: $viewModel.rating)
                .padding(8)
            
            Response(title: "Puntuación de la llamada", text: $viewModel.score)
                .padding(8)
            
            Response(title: "Productos mencionados", text: $viewModel.productsMentioned)
                .padding(8)
            
            Response(title: "Productos interesado", text: $viewModel.productsInterested)
                .padding(8)
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding()
        .task {
            await viewModel.getResumeFrom(phoneCall: 1)
        }
    }
}

struct PhoneCallResume_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallResume()
    }
}
