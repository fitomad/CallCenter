//
//  PhoneCallCell.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI
import CallCenterUI

struct PhoneCallCell: View {
    let model: PhoneCallCell.Model
    
    var body: some View {
        HStack(alignment: .center, spacing: 16.0) {
            Avatar(from: .resource(name: model.avatar))
                .status(.offline)
                .frame(width: 70.0)
                
            
            VStack(alignment: .leading, spacing: 8.0) {
                nameLine
                
                Text(model.overview)
                    .textStyle(.note)
                    .lineLimit(2)
                    .foregroundColor(.secondary)
                
                callDetails
            }
        }
    }
    
    private var nameLine: some View {
        HStack(alignment: .center) {
            Text(model.name)
                .textStyle(size: .regular, weight: .bold)
            
            Spacer()
            
            Text(model.createdAt)
                .textStyle(.note)
                .foregroundColor(.secondary)
        }
    }
    
    private var callDetails: some View {
        HStack(alignment: .center) {
            Label(model.createdAt, systemImage: "calendar")
                .font(.footnote)
                .foregroundColor(.secondary)
            
            Spacer()
            
            Label(model.duration, systemImage: "timer")
                .font(.footnote)
                .foregroundColor(.secondary)
            
            Spacer()
        }
    }
}

extension PhoneCallCell {
    struct Model: Identifiable {
        let name: String
        let avatar: String
        let overview: String
        let createdAt: String
        let duration: String
        let phoneCallId: Int
        
        var id: Int {
            return phoneCallId
        }
    }
}

struct PhoneCallCell_Previews: PreviewProvider {
    static var previews: some View {
        let testModel = PhoneCallCell.Model(name: "Adolfo Vera Blasco",
                                            avatar: "Adam",
                                            overview: "Esta es una llamada de test para probar la celda de las llamadas telefónicas",
                                            createdAt: "16/08/2023",
                                            duration: "13 min",
                                            phoneCallId: 1)
        
        PhoneCallCell(model: testModel)
    }
}
