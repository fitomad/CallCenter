//
//  PhoneCallList.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI

struct PhoneCallList: View {
    @StateObject private var viewModel = DIManager.makePhoneCallListDependencies()
    @EnvironmentObject private var appState: AppState
    
    var body: some View {
        List(selection: $appState.selectedPhoneCall) {
            Text("CALL_LIST_CALL_LABEL")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            ForEach(viewModel.phoneCallRecords) { record in
                PhoneCallCell(model: record)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 8)
            }
        }
        .navigationTitle("CALL_LIST_TITLE")
        .navigationSubtitle("\(viewModel.phoneCallRecords.count) records availables")
        .onAppear {
            try? viewModel.getPhoneCallList()
        }
    }
}

struct PhoneCallList_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallList()
    }
}
