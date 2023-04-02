//
//  File.swift
//  
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation
import SwiftUI

public struct AvatarStatusModifier: ViewModifier {
    private let status: Status
    
    init(status: Status) {
        self.status = status
    }
    
    public func body(content: Content) -> some View {
        content
            .overlay(alignment: .topTrailing) {
                GeometryReader { metrics in
                    Circle()
                        .strokeBorder(self.status.strokeColor, lineWidth: 4.0)
                        .background(Circle().fill(self.status.associattedColor))
                        .offset(x: (metrics.size.width / 1.5))
                        .frame(width: 20, height: 20)
                }
            }

    }
}

extension Avatar {
    public func status(_ newStatus: Status) -> some View {
        let statusModifier = AvatarStatusModifier(status: newStatus)
        return ModifiedContent(content: self, modifier: statusModifier)
    }
}
