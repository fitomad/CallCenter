//
//  OpenAITab.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 17/4/23.
//

import SwiftUI
import CallCenterUI

struct OpenAISettingsView: View {
    @StateObject private var viewModel = DefaultOpenAISettingsViewModel()
    @State private var apiKey = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("OpenAI API Key")
                .textStyle(.title)
                .padding(.horizontal, 16)
            
            TextField("Your personal OpenAI API Key", text: $viewModel.apiKey)
                .font(.body)
                .textFieldStyle(.plain)
                .padding(.horizontal, 16)
            
            Text("Esta es su API key generada desde su cuenta de Open AI. No comparta con nadie esta información.")
                .textStyle(.note)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 16)
        }
        .onAppear {
            viewModel.loadKey()
        }
    }
}

struct OpenAITab_Previews: PreviewProvider {
    static var previews: some View {
        OpenAISettingsView()
    }
}
