//
//  UserRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/5/23.
//

import Foundation

protocol UserRepository {
    func getUser(id: Int) throws -> User
}
