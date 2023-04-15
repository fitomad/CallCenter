//
//  ClientList.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 31/3/23.
//

import SwiftUI

struct ClientList: View {
    @ObservedObject private var viewModel = DIManager.makeUserListDependencies()
    
    var body: some View {
        List {
            Text("CLIENT_LIST_CLIENTS_LABEL")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            ForEach(viewModel.users) { user in
                ClientCell(model: user)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 8)
            }
        }
        .navigationTitle("CLIENT_LIST_TITLE")
        .navigationSubtitle("\(viewModel.users.count) users assigned")
        .onAppear {
            try? viewModel.getUserList()
        }
    }
}

struct ClientList_Previews: PreviewProvider {
    static var previews: some View {
        ClientList()
    }
}
