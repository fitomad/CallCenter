//
//  SidebarView.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI

struct SidebarView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("SIDEBAR_SECTION_OPERATIONS") {
                    Label("SIDEBAR_MENU_CALLS", systemImage: "phone")
                        .font(.headline)
                    
                }
                
                Section("SIDEBAR_SECTION_CLIENTS") {
                    Label("SIDEBAR_MENU_CLIENTS", systemImage: "person")
                        .font(.headline)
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
