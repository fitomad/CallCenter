//
//  AppConfiguration.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 3/4/23.
//

import Foundation

final class AppConfiguration {
    private enum Keys: CustomStringConvertible {
        case apiKeyOpenAI
        
        var description: String {
            switch self {
                case .apiKeyOpenAI:
                    return "OPENAI_API_KEY"
            }
        }
    }
    
    private static var infoDictionary: [String : Any] {
        guard let dictionary = Bundle.main.infoDictionary else {
            fatalError("No Info.plist file avaiblabe")
        }
        
        return dictionary
    }
    
    static var apiKeyOpenAI: String {
        guard let apiKey = infoDictionary[Keys.apiKeyOpenAI.description] as? String else
        {
            fatalError("Key \(Keys.apiKeyOpenAI) not available")
        }
        
        return apiKey
    }
}
