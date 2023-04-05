//
//  PhoneCallDetail.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI
import CallCenterUI

struct PhoneCallTranscription: View {
    @ObservedObject private var viewModel = DefaultPhoneCallTranscriptionViewModel()
    
    var body: some View {
        ScrollView([ .vertical ], showsIndicators: false) {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.transcription) { dialog in
                    let avatarResourceName = dialog.interlocutor == .agent ? "Agent" : "Noelia"
                    let bubleColor = dialog.interlocutor == .agent ? Color.gray : Color.blue
                    
                    Dialog(alignment: dialog.interlocutor == .agent ? .leading : .trailing) {
                        Text(dialog.content)
                            .font(.body)
                            .padding(8)
                            .background(bubleColor)
                            .foregroundColor(.white)
                            .cornerRadius(8.0)
                            .frame(maxWidth: .infinity, alignment: dialog.interlocutor == .agent ? .leading : .trailing)
                            .fixedSize(horizontal: false, vertical: true)
                    } avatar: {
                        Avatar(from: .resource(name: avatarResourceName))
                            .frame(width: 50, height: 50)
                    } details: {
                        Text("Enviado @ 11:32")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .padding(.horizontal, 8)
                    }
                    .padding(.vertical, 8)
                }
            }
            .padding(16)
        }
        .onAppear {
            viewModel.getTranscriptionFor(phoneCall: 2)
        }
    }
}

struct PhoneCallDetail_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallTranscription()
    }
}
