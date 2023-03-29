//
//  UserLoader.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

final class UserLoader {
    private let jsonDecoder = JSONDecoder()
    
    func loadUsers() throws -> [UserDTO] {
        guard let jsonFileURL = Bundle.main.url(forResource: "users", withExtension: "json") else {
            throw UserError.fileNotFound
        }
        
        guard let data = try? Data(contentsOf: jsonFileURL) else  {
            throw UserError.decoding
        }
        
        do {
            let users = try jsonDecoder.decode([UserDTO].self, from: data)
            
            return users
        } catch let error {
            print("🚨 decoding error. \(error)")
            throw UserError.malformedContent
        }
    }
}
