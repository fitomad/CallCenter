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
    
    static func makePhoneCallTranscriptionDependencies() -> DefaultPhoneCallTranscriptionViewModel {
        let userRepository = StorageUserRepository()
        let useCase = DefaultPhoneCallTranscriptionUseCase(userRepository: userRepository)
        let viewModel = DefaultPhoneCallTranscriptionViewModel(useCase: useCase)
        
        return viewModel
    }
    
    static func makePhoneCallResumeDependencies() -> DefaultPhoneCallResumeViewModel {
        let useCases = DIManager.makePhoneCallResumeOperation()
        let facadeOperations = PhoneCallResumeOperations(useCases: useCases)
        
        let viewModel = DefaultPhoneCallResumeViewModel(useCase: facadeOperations)
        
        return viewModel
    }
    
    private static func makePhoneCallResumeOperation() -> PhoneCallResumeOperations.UseCase {
        let resumeRepository = ChatGPTPhoneCallResumeRepository()
        let resumeUseCase = DefaultPhoneCallResumeUseCase(repository: resumeRepository)
        
        let sentimentRepository = ChatGPTPhoneCallSentimentRepository()
        let sentimentUseCase = DefaultPhoneCallSentimentUseCase(repository: sentimentRepository)
        
        let improvementsRepository = ChatGPTPhoneCallImprovementRepository()
        let improvementUseCase = DefaultPhoneCallImprovementUseCase(repository: improvementsRepository)
        
        let ratingRepository = ChatGPTPhoneCallRatingRepository()
        let ratingUseCase = DefaultPhoneCallRatingUseCase(repository: ratingRepository)
        
        let scoreRepository = ChatGPTPhoneCallScoreRepository()
        let scoreUseCase = DefaultPhoneCallScoreUseCase(repository: scoreRepository)
        
        let mentionedRepository = ChatGPTPhoneCallProductsMentionedRepository()
        let mentionedUseCase = DefaultPhoneCallProductsMentionedUseCase(repository: mentionedRepository)
        
        let interestedRepository = ChatGPTPhoneCallProductsInterestedRepository()
        let interestedUseCase = DefaultPhoneCallProductsInterestedUseCase(repository: interestedRepository)
        
        let useCases = PhoneCallResumeOperations.UseCase(resumeUseCase: resumeUseCase,
                                                         sentimentUseCase: sentimentUseCase,
                                                         improvementUseCase: improvementUseCase,
                                                         ratingUseCase: ratingUseCase,
                                                         scoreUseCase: scoreUseCase,
                                                         productsMentionedUseCase: mentionedUseCase,
                                                         productsInterestedUseCase: interestedUseCase)
        
        return useCases
    }
}
