//
//  StorageUserListRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

final class StorageUserListRepository: UserListRepository {
    private let userLoader = CallCenterLoader()
    
    func getUserList() throws -> [User] {
        guard let dtoUsers = try? userLoader.loadUsers() else {
            throw CallCenterError.datasource
        }
        
        let users = dtoUsers.map { dtoUser in
            User(id: dtoUser.id,
                 name: dtoUser.name,
                 avatarId: dtoUser.avatarId,
                 phoneNumber: dtoUser.phoneNumber)
        }
        
        return users
    }
}
