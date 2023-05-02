//
//  StorageUserRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/5/23.
//

import Foundation

final class StorageUserRepository: UserRepository {
    private let userLoader = CallCenterLoader()
    
    func getUser(id: Int) throws -> User {
        guard let dtoUsers = try? userLoader.loadUsers() else {
            throw CallCenterError.datasource
        }
        
        guard let dtoUser = dtoUsers.filter({ $0.id == id }).first else {
            throw CallCenterError.datasource
        }
        
        let user = User(id: dtoUser.id,
                        name: dtoUser.name,
                        avatarId: dtoUser.avatarId,
                        phoneNumber: dtoUser.phoneNumber)
        
        return user
    }
}
