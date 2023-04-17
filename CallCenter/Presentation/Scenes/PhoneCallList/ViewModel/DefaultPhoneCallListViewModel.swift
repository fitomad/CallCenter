//
//  DefaultPhoneCallListViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 30/3/23.
//

import Foundation

final class DefaultPhoneCallListViewModel: PhoneCallListViewModel, ObservableObject {
    @Published private(set) var phoneCallRecords = [PhoneCallCell.Model]()
    
    private let useCase: GetPhoneCallList
    
    init(useCase: GetPhoneCallList) {
        self.useCase = useCase
    }
    
    func getPhoneCallList() throws {
        do {
            let records = try useCase.getPhoneCallList()
            
            self.phoneCallRecords = records.map { record in
                let model = PhoneCallCell.Model(name: record.user.name,
                                                avatar: record.user.avatarId,
                                                overview: record.phoneCall.overview,
                                                createdAt: record.phoneCall.formattedCreatedAtDate,
                                                duration: record.phoneCall.formattedDuration,
                                                phoneCallId: record.phoneCall.fileId)
                
                return model
            }
        } catch let error {
            
        }
    }
}
