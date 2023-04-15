//
//  ContentView.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 27/3/23.
//

import SwiftUI

struct CallCenterView: View {
    @StateObject private var appState = AppState()
    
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
            PhoneCallView()
        }
        .environmentObject(appState)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        CallCenterView()
    }
}
