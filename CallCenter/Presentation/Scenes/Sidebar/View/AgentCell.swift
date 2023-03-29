//
//  AgentCell.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI
import CallCenterUI

struct AgentCell: View {
    var body: some View {
        HStack(alignment: .center) {
            Avatar(from: .resource(name: "Agent"))
                .frame(width: 60, height: 60)
            
            
            VStack(alignment: .leading, spacing: 16.0) {
                Text("John Appleseed")
                    .textStyle(.body)
                
                Text("LEVEL SENIOR AGENT")
                    .textStyle(.note)
            }
            
            Spacer()
        }
    }
}

struct AgentCell_Previews: PreviewProvider {
    static var previews: some View {
        AgentCell()
    }
}
