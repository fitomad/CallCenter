//
//  PhoneCallListRepository.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation

protocol PhoneCallListRepository {
    func getPhoneCallList() throws -> [PhoneCall]
}
