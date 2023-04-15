//
//  SidebarView.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI

struct SidebarView: View {
    @EnvironmentObject private var appState: AppState
    
    var body: some View {
        NavigationStack {
            List {
                Section("SIDEBAR_SECTION_OPERATIONS") {
                    Label("SIDEBAR_MENU_CALLS", systemImage: "phone")
                        .font(.headline)
                        .onTapGesture {
                            appState.selectedMenu = .calls
                        }
                }
                
                Section("SIDEBAR_SECTION_CLIENTS") {
                    Label("SIDEBAR_MENU_CLIENTS", systemImage: "person")
                        .font(.headline)
                        .onTapGesture {
                            appState.selectedMenu = .clients
                        }
                }
            }
            .listStyle(.sidebar)
            
            Spacer()
            
            AgentCell()
                .padding(16.0)
                
        }
    }
}

struct SidebarView_Previews: PreviewProvider {
    static var previews: some View {
        SidebarView()
    }
}
