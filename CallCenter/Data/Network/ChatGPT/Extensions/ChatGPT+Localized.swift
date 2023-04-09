//
//  ChatGPT+Localized.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 3/4/23.
//

import Foundation

extension ChatGPT {
    func localizedPrompt(_ key: String) -> String {
        NSLocalizedString(key, tableName: "Prompts", comment: "")
    }
}
