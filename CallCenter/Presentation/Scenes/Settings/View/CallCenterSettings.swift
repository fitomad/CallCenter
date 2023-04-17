//
//  CallCenterSettings.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 17/4/23.
//

import SwiftUI

struct CallCenterSettings: View {
    var body: some View {
        TabView {
            OpenAISettingsView()
                .tabItem {
                    Label("OpenAI", systemImage: "brain.head.profile")
                }
        }
    }
}

struct CallCenterSettings_Previews: PreviewProvider {
    static var previews: some View {
        CallCenterSettings()
    }
}
