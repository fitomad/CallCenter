//
//  File.swift
//  
//
//  Created by Adolfo Vera Blasco on 2/4/23.
//

import Foundation
import SwiftUI

public enum Status {
    case online
    case offline
    case none
    
    var associattedColor: Color {
        switch self {
            case .online:
                return .green
            case .offline:
                return .red
            case .none:
                return .black.opacity(0.0)
        }
    }
    
    var strokeColor: Color {
        switch self {
            case .none:
                return .white.opacity(0.0)
            default:
                return .white
        }
    }
}
