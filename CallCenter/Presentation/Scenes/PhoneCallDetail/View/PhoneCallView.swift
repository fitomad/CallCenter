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
                    PhoneCallTranscription()
                case .resume:
                    PhoneCallResume()
            }
        }
        .toolbar {
            Button {
                self.viewSelector = .resume
            } label: {
                Image(systemName: "waveform.path.ecg")
                    .font(.body)
            }
            
            Button {
                self.viewSelector = .detail
            } label: {
                Image(systemName: "bubble.left.and.bubble.right")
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
