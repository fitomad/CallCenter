//
//  PhoneCallResume.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 30/3/23.
//

import SwiftUI

struct PhoneCallResume: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Phone Call Resume")
                .font(.largeTitle)
                .foregroundColor(.secondary)
            
            Text("Lorem impsum etx...")
                .textStyle(.body)
        }
    }
}

struct PhoneCallResume_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallResume()
    }
}
