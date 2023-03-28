//
//  ContentView.swift
//  CallCenter
//
//  Created by Adolfo Vera Blasco on 27/3/23.
//

import SwiftUI

struct CallCenterView: View {
    var body: some View {
        NavigationSplitView {
            Text("sidebar")
        } content: {
            Text("content")
        } detail: {
            Text("detail")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        CallCenterView()
    }
}
