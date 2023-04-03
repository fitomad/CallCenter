//
//  PhoneCallView.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import SwiftUI

struct PhoneCallView: View {
    @State private var viewSelector: PhoneCallView.Kind = .none
    
    var body: some View {
        Group {
            switch self.viewSelector {
                case .none:
                    Text("No phone call selected")
                        .font(.largeTitle)
                        .foregroundColor(.secondary)
                case .detail:
                    PhoneCallDetail()
                case .resume:
                    PhoneCallResume()
            }
        }
        .toolbar {
            Button {
                self.viewSelector = .resume
            } label: {
                Image(systemName: "text.word.spacing")
                    .font(.body)
            }
            
            Button {
                self.viewSelector = .detail
            } label: {
                Image(systemName: "loupe")
                    .font(.body)
            }
        }
    }
}

extension PhoneCallView {
    private enum Kind {
        case none
        case detail
        case resume
    }
}

struct PhoneCallView_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallView()
    }
}
