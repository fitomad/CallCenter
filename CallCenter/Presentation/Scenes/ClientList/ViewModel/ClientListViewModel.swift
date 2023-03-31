//
//  ClientListViewModel.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 31/3/23.
//

import Foundation

protocol ClientListViewModelInput {
    func getUserList() throws
}

protocol ClientListViewModelOutput {
    var users: [ClientCell.Model] { get }
}

typealias ClientListViewModel = ClientListViewModelInput & ClientListViewModelOutput
