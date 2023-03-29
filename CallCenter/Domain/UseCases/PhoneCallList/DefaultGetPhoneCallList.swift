//
//  DefaultGetPhoneCallList.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

final class DefaultGetPhoneCallList: GetPhoneCallList {
    private let userRepository: UserListRepository
    private let phoneCallRepository: PhoneCallListRepository
    
    init(userRepository: UserListRepository, phoneCallRepository: PhoneCallListRepository) {
        self.userRepository = userRepository
        self.phoneCallRepository = phoneCallRepository
    }
    
    func getPhoneCallList() throws -> [PhoneCallRecord] {
        guard let dtoUsers = try? userRepository.getUserList(),
              let dtoPhoneCalls = try? phoneCallRepository.getPhoneCallList()
        else {
            throw CallCenterError.datasource
        }
        
        let records: [PhoneCallRecord] = dtoPhoneCalls.compactMap { dtoPhoneCall -> PhoneCallRecord? in
            guard let dtoUser = dtoUsers.filter({ $0.id == dtoPhoneCall.userId }).first else {
                return nil
            }
            
            let user = User(id: dtoUser.id,
                            name: dtoUser.name,
                            avatarId: dtoUser.avatarId)
            
            let phoneCall = PhoneCall(id: dtoPhoneCall.id,
                                      userId: dtoPhoneCall.userId,
                                      overview: dtoPhoneCall.overview,
                                      createdAt: dtoPhoneCall.createdAt,
                                      duration: .seconds(dtoPhoneCall.duration))
            
            let record = PhoneCallRecord(phoneCall: phoneCall, user: user)
            
            return record
        }
        
        return records
    }
}
