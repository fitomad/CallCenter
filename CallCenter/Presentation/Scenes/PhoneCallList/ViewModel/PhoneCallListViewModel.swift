//
//  PhoneCallListViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 30/3/23.
//

import Foundation

protocol PhoneCallListViewModelInput {
    var phoneCallRecords: [PhoneCallCell.Model] { get }
}

protocol PhoneCallListViewModelOutput {
    func getPhoneCallList() throws
}

typealias PhoneCallListViewModel = PhoneCallListViewModelInput & PhoneCallListViewModelOutput
