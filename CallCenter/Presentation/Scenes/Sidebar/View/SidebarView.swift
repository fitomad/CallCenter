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
                Section("Operations") {
                    Label("Phone Calls", systemImage: "phone")
                        .font(.headline)
                    
                }
                
                Section("Clients") {
                    Label("My clients", systemImage: "person")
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
