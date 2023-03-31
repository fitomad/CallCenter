//
//  DIManager.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 30/3/23.
//

import Foundation

final class DIManager {
    static func makePhoneCallListDependencies() -> DefaultPhoneCallListViewModel {
        // repos
        let phoneCallRepository = StoragePhoneCallListRepository()
        let userRepository = StorageUserListRepository()
        // use case
        let useCase = DefaultGetPhoneCallList(userRepository: userRepository, phoneCallRepository: phoneCallRepository)
        // view model
        let viewModel = DefaultPhoneCallListViewModel(useCase: useCase)
        
        return viewModel
    }
}
