//
//  PhoneCallDetail.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 28/3/23.
//

import SwiftUI
import CallCenterUI

struct PhoneCallDetail: View {
    @ObservedObject private var viewModel = DefaultPhoneCallDetailViewModel()
    
    var body: some View {
        ScrollView([ .vertical ], showsIndicators: false) {
            //VStack(alignment: .leading) {
                ForEach(viewModel.transcription) { dialog in
                    Dialog {
                        Text(dialog.content)
                            .font(.body)
                            .multilineTextAlignment(.leading)
                            .padding(8)
                            .background(dialog.interlocutor == .agent ? Color.pink : Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8.0)
                            .frame(maxWidth: .infinity, alignment: dialog.interlocutor == .agent ? .leading : .trailing)
                    } avatar: {
                        Avatar(from: .resource(name: "Mary"))
                            .frame(width: 50, height: 50)
                    } details: {
                        Text("enviado @ 11:32")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .padding(.horizontal, 8)
                    }
                    .frame(maxHeight: .infinity)
                    .padding(.vertical, 8)
                }
            //}
            //.fixedSize(horizontal: false, vertical: false)
            //.frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .onAppear {
            viewModel.getTranscriptionFor(phoneCall: 1)
        }
    }
}

struct PhoneCallDetail_Previews: PreviewProvider {
    static var previews: some View {
        PhoneCallDetail()
    }
}
