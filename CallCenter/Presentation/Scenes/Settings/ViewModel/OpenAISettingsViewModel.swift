//
//  OpenAISettingsViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/5/23.
//

import Foundation

protocol OpenAISettingsViewModelInput {
    func loadKey()
    func saveKey(_ apiKey: String)
}

protocol OpenAISettingsViewModelOutput {
    var apiKey: String { get }
}

typealias OpenAISettingsViewModel = OpenAISettingsViewModelInput & OpenAISettingsViewModelOutput
