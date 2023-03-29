//
//  File.swift
//  
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation
import SwiftUI

public enum Status {
    case online
    case offline
    case none
}

public struct AvatarStatusModifier: ViewModifier {
    public func body(content: Content) -> some View {
        content
        content
            .overlay(alignment: .topTrailing) {
                GeometryReader { metrics in
                    Circle()
                        .strokeBorder(.white, lineWidth: 12.0)
                        .background(Circle().fill(.green))
                        .offset(x: metrics.size.width / 4.0)
                }
            }

    }
}

extension Avatar {
    public func status(_ newStatus: Status) -> some View {
        ModifiedContent(content: self, modifier: AvatarStatusModifier())
    }
}
