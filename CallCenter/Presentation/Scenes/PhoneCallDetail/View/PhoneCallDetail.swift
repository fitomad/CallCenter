//
//  PhoneCallDetail.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI

struct PhoneCallDetail: View {
    var body: some View {
        Text("No phone call selected")
            .font(.largeTitle)
            .foregroundColor(.secondary)
            .toolbar {
                Button {
                    print("detalles")
                } label: {
                    Image(systemName: "text.word.spacing")
                        .font(.body)
                }
                
                Button {
                    print("detalles")
                } label: {
                    Image(systemName: "loupe")
                        .font(.body)
                }
            }
    }
}

struct PhoneCallDetail_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallDetail()
    }
}
