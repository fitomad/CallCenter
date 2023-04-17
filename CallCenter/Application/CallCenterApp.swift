//
//  CallCenterApp.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 27/3/23.
//

import SwiftUI

@main
struct CallCenterApp: App {
    var body: some Scene {
        WindowGroup {
            CallCenterView()
        }
        
        Settings {
            CallCenterSettings()
                .frame(width: 400, height: 150)
        }
    }
}
