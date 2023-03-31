//
//  DefaultClientListViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 31/3/23.
//

import Foundation

final class DefaultClientListViewModel: ClientListViewModel, ObservableObject {
    @Published private(set) var users = [ClientCell.Model]()
    
    private let useCase: GetUserList
    
    init(useCase: GetUserList) {
        self.useCase = useCase
    }
    
    func getUserList() throws {
        do {
            let users = try self.useCase.getUserList()
            
            self.users = users.map { user in
                ClientCell.Model(name: user.name,
                                 avatar: user.avatarId,
                                 phoneNumber: user.phoneNumber)
            }
        } catch let error {
            
        }
    }
}
