//
//  AppState.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 15/4/23.
//

import Foundation

final class AppState: ObservableObject {
    enum Menu {
        case calls
        case clients
    }
    
    @Published var selectedMenu: Menu = .calls
    @Published var selectedPhoneCall = ""
}
