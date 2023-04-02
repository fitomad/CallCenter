//
//  SwiftUIView.swift
//  
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import SwiftUI

public struct Dialog: View {
    private let text: String
    private let user: String
    
    public var body: some View {
        Text(text)
            .font(.body)
    }
    
    public init(text: String, by user: String) {
        self.text = text
        self.user = user
    }
}

struct Dialog_Previews: PreviewProvider {
    static var previews: some View {
        Dialog(text: "", by: "")
    }
}
