//
//  SwiftUIView.swift
//  
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import SwiftUI
import AppKit

public struct Avatar: View {
    private let source: Avatar.Source
    
    public var body: some View {
        sourcedImage
            .clipShape(Circle())
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    public init(from source: Avatar.Source) {
        self.source = source
    }
    
    @ViewBuilder var sourcedImage: some View {
        switch self.source {
            case .resource(let name):
                let image = Image(name)
                applyModifiersToImage(image)
                
            case .url(let value):
                AsyncImage(url: value) { phase in
                    switch phase {
                        case .success(let image):
                            applyModifiersToImage(image)
                        case .failure:
                            Rectangle()
                                .background(Color(nsColor: NSColor.controlBackgroundColor))
                        case .empty:
                            ProgressView()
                    }
                }
        }
    }
    
    private func applyModifiersToImage(_ image: Image) -> some View {
        image
            .renderingMode(.original)
            .resizable()
            .aspectRatio(1/1, contentMode: .fit)
    }
}

extension Avatar {
    public enum Source {
        case url(value: URL)
        case resource(name: String)
    }
}

struct SwiftUIView_Previews: PreviewProvider {
    static var previews: some View {
        Avatar(from: .resource(name: "test"))
    }
}
