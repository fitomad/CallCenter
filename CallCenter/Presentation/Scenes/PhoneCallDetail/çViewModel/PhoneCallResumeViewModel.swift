//
//  PhoneCallResumeViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 7/4/23.
//

import Foundation

protocol PhoneCallResumeViewModelInput {
    
}

protocol PhoneCallResumeViewModelOutput {
    func getResumeFrom(phoneCall id: Int) async
}

typealias PhoneCallResumeViewModel = PhoneCallResumeViewModelInput & PhoneCallResumeViewModelOutput
