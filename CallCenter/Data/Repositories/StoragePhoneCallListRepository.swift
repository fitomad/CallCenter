//
//  StoragePhoneCallRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

final class StoragePhoneCallListRepository: PhoneCallListRepository {
    private let userLoader = CallCenterLoader()
    
    func getPhoneCallList() throws -> [PhoneCall] {
        guard let dtoPhoneCalls = try? userLoader.loadPhoneCalls() else {
            throw CallCenterError.datasource
        }
        
        let phoneCalls = dtoPhoneCalls.map { dtoPhoneCall in
            let phoneCall = PhoneCall(id: dtoPhoneCall.id,
                                      userId: dtoPhoneCall.userId,
                                      overview: dtoPhoneCall.overview,
                                      createdAt: dtoPhoneCall.createdAt,
                                      duration: .seconds(dtoPhoneCall.duration),
                                      fileId: dtoPhoneCall.fileId)
            
            return phoneCall
        }
        
        return phoneCalls
    }
}
