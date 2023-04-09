//
//  SwiftUIView.swift
//  
//
//  Created by Adolfo Vera Blasco on 9/4/23.
//

import SwiftUI

public struct Response: View {
    @Binding var title: String
    @Binding var text: String
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .textStyle(.title)
            
            Text(text)
                .textStyle(.body)
        }
    }
    
    public init(title: Binding<String>, text: Binding<String>) {
        self._title = title
        self._text = text
    }
    
    public init(title: String, text: Binding<String>) {
        self._title = .constant(title)
        self._text = text
    }
}

struct Response_Previews: PreviewProvider {
    static var previews: some View {
        Response(title: .constant("The Title"), text: .constant("This is the response"))
    }
}
