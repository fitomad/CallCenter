//
//  File.swift
//  
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation
import SwiftUI

public struct DialogViewModifier: ViewModifier {
    public func body(content: Content) -> some View {
        content
            .padding()
            .background(.quaternary, in: Capsule())
    }
}
