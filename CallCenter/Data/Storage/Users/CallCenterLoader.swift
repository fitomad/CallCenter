//
//  UserLoader.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

final class CallCenterLoader {
    private let jsonDecoder: JSONDecoder
    
    init() {
        self.jsonDecoder = JSONDecoder()
        jsonDecoder.dateDecodingStrategy = .formatted(DateFormatter.phoneCallDateFormatter)
    }
    
    func loadUsers() throws -> [UserDTO] {
        let users: [UserDTO] = try loadFrom(file: "users")
        
        return users
    }
    
    func loadPhoneCalls() throws -> [PhoneCallDTO] {
        let phoneCalls: [PhoneCallDTO] = try loadFrom(file: "phone-calls")
        
        return phoneCalls
    }
    
    private func loadFrom<Element: Decodable>(file: String, extension fileExtension: String = "json") throws -> Element {
        guard let jsonFileURL = Bundle.main.url(forResource: file, withExtension: fileExtension) else {
            throw UserError.fileNotFound
        }
        
        guard let data = try? Data(contentsOf: jsonFileURL) else  {
            throw UserError.decoding
        }
        
        do {
            let users = try jsonDecoder.decode(Element.self, from: data)
            
            return users
        } catch let error {
            print("🚨 decoding error. \(error)")
            throw UserError.malformedContent
        }
    }
}
