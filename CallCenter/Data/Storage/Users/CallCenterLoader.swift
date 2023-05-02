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
    
    func loadPhoneCall(_ id: Int) throws -> PhoneCallDTO {
        let phoneCalls = try self.loadPhoneCalls()
        
        guard let phoneCall = phoneCalls.filter({ $0.id == id }).first else {
            throw UserError.fileNotFound
        }
        
        return phoneCall
    }
    
    func loadTextFor(phoneCall id: Int) throws -> String {
        let file = "Call-\(id)"
        
        guard let transcriptionFileURL = Bundle.main.url(forResource: file, withExtension: "txt") else {
            throw UserError.fileNotFound
        }
        
        guard let transcription = try? String(contentsOf: transcriptionFileURL, encoding: .utf8) else {
            throw UserError.decoding
        }
        
        return transcription
    }
    
    func loadTranscriptionFor(phoneCall id: Int) throws -> [Transcription] {
        let file = "Call-\(id)"
        
        guard let transcriptionFileURL = Bundle.main.url(forResource: file, withExtension: "txt") else {
            print("🚨 \(file) not found")
            throw UserError.fileNotFound
        }
        
        guard let transcription = try? String(contentsOf: transcriptionFileURL, encoding: .utf8) else {
            throw UserError.decoding
        }
        
        let dialogs = transcription.split(separator: "\n").compactMap{String($0)}
        
        let transcriptions = dialogs.compactMap { dialog -> Transcription? in
            let parts = dialog.split(separator: ":")
            
            guard let interlocutor = parts.first,
                  let content = parts.last
            else
            {
                return nil
            }
            
            let speaker = String(interlocutor) == "Operador" ? Transcription.Interlocutor.agent : Transcription.Interlocutor.client
            let transcription = Transcription(interlocutor: speaker, content: String(content))
            
            return transcription
        }
        
        return transcriptions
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
