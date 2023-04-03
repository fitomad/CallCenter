//
//  DefaultGetUserList.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

final class DefaultGetUserList: GetUserList {
    private let repository: UserListRepository
    
    init(repository: UserListRepository) {
        self.repository = repository
    }
    
    func getUserList() throws -> [User] {
        return try repository.getUserList()
    }
}
