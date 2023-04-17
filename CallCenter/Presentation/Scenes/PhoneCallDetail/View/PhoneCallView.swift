//
//  PhoneCallView.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import SwiftUI

struct PhoneCallView: View {
    @State private var viewSelector: PhoneCallView.Kind = .none
    
    var phoneCallID: Int? {
        didSet {
            if phoneCallID == nil {
                self.viewSelector = .none
            }
        }
    }
    
    var body: some View {
        Group {
            switch self.viewSelector {
                case .none:
                    Text("CALL_NO_SELECTED")
                        .font(.largeTitle)
                        .foregroundColor(.secondary)
                case .detail:
                    if let phoneCallID {
                        PhoneCallTranscription(phoneCallID: phoneCallID)
                    }
                        
                case .resume:
                    if let phoneCallID {
                        PhoneCallResume(phoneCallID: phoneCallID)
                    }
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
        PhoneCallView(phoneCallID: 0)
    }
}
