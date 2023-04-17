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
    
    @Published var selectedMenu: Menu = .calls {
        didSet {
            if selectedMenu == .calls {
                self.selectedPhoneCall = nil
            }
        }
    }
    
    @Published var selectedPhoneCall: Int? = 0
    
    func reset() {
        self.selectedMenu = .calls
        self.selectedPhoneCall = 0
    }
}
