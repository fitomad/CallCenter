//
//  DefaultOpenAISettingsViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/5/23.
//

import Foundation

final class DefaultOpenAISettingsViewModel: ObservableObject, OpenAISettingsViewModel {
    @Published var apiKey: String = "" {
        didSet {
            self.saveKey(apiKey)
        }
    }
    
    func loadKey() {
        self.apiKey = UserDefaults.standard.string(forKey: "APIKeyOpenAI") ?? ""
    }
    
    func saveKey(_ apiKey: String) {
        UserDefaults.standard.set(apiKey, forKey: "APIKeyOpenAI")
    }
}
