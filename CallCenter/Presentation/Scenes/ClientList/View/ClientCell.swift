//
//  ClientCell.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 31/3/23.
//

import SwiftUI
import CallCenterUI

struct ClientCell: View {
    let model: ClientCell.Model
    
    var body: some View {
        HStack(alignment: .center, spacing: 16.0) {
            Avatar(from: .resource(name: model.avatar))
                .status(.none)
                .frame(width: 50.0)
            
            VStack(alignment: .leading, spacing: 8.0) {
                nameLine
                
                Text(model.phoneNumber)
                    .textStyle(.body)
                    .foregroundColor(.secondary)
            }
        }
    }
    
    private var nameLine: some View {
        HStack(alignment: .center, spacing: 8.0) {
            Text(model.name)
                .textStyle(size: .regular, weight: .bold)
            
            Spacer()
            
            Label("\(model.incomingCalls)", systemImage: "phone.arrow.up.right.fill")
                .font(.footnote)
                .foregroundColor(.secondary)
            
            Label("\(model.outcomingCalls)", systemImage: "phone.arrow.down.left.fill")
                .font(.footnote)
                .foregroundColor(.secondary)
        }
    }
}

extension ClientCell {
    struct Model: Identifiable {
        let name: String
        let avatar: String
        let phoneNumber: String
        
        let incomingCalls = Int.random(in: 1...8)
        let outcomingCalls = Int.random(in: 5...25)
        
        var id: String {
            return self.phoneNumber
        }
    }
}

struct ClientCell_Previews: PreviewProvider {
    static var previews: some View {
        let clientModel = ClientCell.Model(name: "John Appleseed",
                                           avatar: "Alfonso",
                                           phoneNumber: "+34 766 123 321")
        
        ClientCell(model: clientModel)
    }
}
