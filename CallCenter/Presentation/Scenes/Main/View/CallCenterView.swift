//
//  ContentView.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 27/3/23.
//

import SwiftUI

struct CallCenterView: View {
    @StateObject private var appState = AppState()
    
    @State private var phoneCall: Int? = nil
    
    var body: some View {
        NavigationSplitView {
            SidebarView()
        } content: {
            switch appState.selectedMenu {
                case .calls:
                    PhoneCallList()
                case .clients:
                    ClientList()
            }
            
        } detail: {
            PhoneCallView(phoneCallID: phoneCall)
                .onReceive(appState.$selectedPhoneCall) { newPhoneCall in
                    if let newPhoneCall {
                        self.phoneCall = newPhoneCall
                    }
                }
        }
        .environmentObject(appState)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        CallCenterView()
    }
}
