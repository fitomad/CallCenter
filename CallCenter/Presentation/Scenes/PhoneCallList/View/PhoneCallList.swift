//
//  PhoneCallList.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI

struct PhoneCallList: View {
    @ObservedObject private var viewModel = DIManager.makePhoneCallListDependencies()
    
    var body: some View {
        List {
            Text("Phone Calls")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            ForEach(viewModel.phoneCallRecords) { record in
                PhoneCallCell(model: record)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 8)
            }
        }
        .navigationTitle("Phone calls")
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
