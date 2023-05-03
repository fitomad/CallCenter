//
//  PhoneCallDetail.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI
import CallCenterUI

struct PhoneCallTranscription: View {
    @StateObject private var viewModel = DIManager.makePhoneCallTranscriptionDependencies()
    @EnvironmentObject private var appState: AppState
    
    @State private var showTags = false
    
    var body: some View {
        ScrollView([ .vertical ], showsIndicators: false) {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.transcription) { dialog in
                    let avatarResourceName = dialog.interlocutor == .agent ? "Agent" : viewModel.clientAvatar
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
                        detailsFor(transcription: dialog)
                    }
                    .padding(.vertical, 8)
                }
            }
            .padding(16)
        }
        .onAppear {
            if let selectedPhoneCall = appState.selectedPhoneCall {
                viewModel.getTranscriptionFor(phoneCall: selectedPhoneCall)
                viewModel.getUserFor(phoneCall: selectedPhoneCall)
            }
        }
        .onReceive(appState.$selectedPhoneCall) { newPhoneCallSelected in
            if let newPhoneCallSelected {
                viewModel.getTranscriptionFor(phoneCall: newPhoneCallSelected)
                viewModel.getUserFor(phoneCall: newPhoneCallSelected)
            }
        }
    }
    
    @ViewBuilder private func detailsFor(transcription: Transcription) -> some View {
        if transcription.analysis.containsEntities {
            HStack(alignment: .center) {
                Text(transcription.analysis.entities.joined(separator: ", "))
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .opacity(self.showTags ? 1.0 : 0.0)
                    .padding(.horizontal, 8)
                    .animation(.easeIn, value: self.showTags)
                
                Circle()
                    .fill(Color.red)
                    .frame(width: 8, height: 8)
                    .onTapGesture {
                        self.showTags.toggle()
                    }
                
                Text("Enviado @ 11:32")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 8)
            }
        } else {
            Text("Enviado @ 11:32")
                .font(.footnote)
                .foregroundColor(.secondary)
                .padding(.horizontal, 8)
        }
    }
}

struct PhoneCallTranscription_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallTranscription()
    }
}
