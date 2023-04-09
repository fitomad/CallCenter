//
//  DIManager.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 30/3/23.
//

import Foundation

final class DIManager {
    static func makePhoneCallListDependencies() -> DefaultPhoneCallListViewModel {
        let phoneCallRepository = StoragePhoneCallListRepository()
        let userRepository = StorageUserListRepository()

        let useCase = DefaultGetPhoneCallList(userRepository: userRepository, phoneCallRepository: phoneCallRepository)

        let viewModel = DefaultPhoneCallListViewModel(useCase: useCase)
        
        return viewModel
    }
    
    static func makeUserListDependencies() -> DefaultClientListViewModel {
        let userRepository = StorageUserListRepository()
  
        let useCase = DefaultGetUserList(repository: userRepository)
        // view model
        let viewModel = DefaultClientListViewModel(useCase: useCase)
        
        return viewModel
    }
    
    static func makePhoneCallResumeDependencies() -> DefaultPhoneCallResumeViewModel {
        let resumeRepository = ChatGPTPhoneCallResumeRepository()
        
        let resumeUseCase = DefaultPhoneCallResumeUseCase(repository: resumeRepository)
        
        let viewModel = DefaultPhoneCallResumeViewModel(useCase: resumeUseCase)
        
        return viewModel
    }
}
