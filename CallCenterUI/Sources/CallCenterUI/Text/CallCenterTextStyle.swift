//
//  File.swift
//  
//
//  Created by Adolfo Vera Blasco on 29/3/23.
//

import Foundation
import SwiftUI

public struct CallCenterTextStyle: ViewModifier {
    private var size: CallCenterTextSize
    private var weight: CallCenterTextWeight
    private var width: CallCenterTextWidth
    
    private var fontSize: CGFloat {
        switch size {
            case .extraExtraLarge: return 20
            case .extraLarge: return 18
            case .large: return 16
            case .regular: return 14
            case .small : return 12
            case .extraSmall: return 10
        }
    }
    
    private var lineHeight: CGFloat {
        switch size {
            case .extraExtraLarge: return 1.05
            case .extraLarge: return 1.05
            case .large: return 1.05
            case .regular: return 1.05
            case .small : return 1.05
            case .extraSmall: return 1.05
        }
    }
    
    private var fontWidth: Font.Width {
        switch width {
            case .expanded:
                return .expanded
            case .standard:
                return .standard
            case .compressed:
                return .compressed
        }
    }
    
    public init(_ size: CallCenterTextSize = .regular, weight: CallCenterTextWeight = .regular, width: CallCenterTextWidth = .standard){
        self.size = size
        self.weight = weight
        self.width = width
    }
    
    public init(_ kind: CalleCenterTextKind) {
        self.weight = kind.fontWeigt
        self.size = kind.size
        self.width = kind.fontWidth
    }
        
    public func body(content: Content) -> some View {
        content
            .font(.system(size: self.fontSize, weight: self.weight.fontWeight))
            .fontWidth(self.fontWidth)
            .lineSpacing(self.lineHeight)
            .foregroundColor(.primary)
    }
}

extension CallCenterTextStyle {
    public enum CalleCenterTextKind {
        case largeTitle
        case title
        case body
        case note
        case data
        
        var size: CallCenterTextSize {
            switch self {
                case .largeTitle:
                    return .extraExtraLarge
                case .title:
                    return .extraLarge
                case .body:
                    return .regular
                case .note:
                    return .small
                case .data:
                    return .small
            }
        }
        
        var fontWeigt: CallCenterTextWeight {
            switch self {
                case .largeTitle, .title:
                    return .bold
                case .body:
                    return .regular
                case .note:
                    return .regular
                case .data:
                    return .regular
            }
        }
        
        var fontWidth: CallCenterTextWidth {
            switch self {
                case .largeTitle, .title:
                    return .compressed
                case .body, .note:
                    return .standard
                case .data:
                    return .compressed
            }
        }
    }
}

extension CallCenterTextStyle {
    public enum CallCenterTextSize {
        case extraExtraLarge
        case extraLarge
        case large
        case regular
        case small
        case extraSmall
    }
    
    public enum CallCenterTextWeight {
        case bold
        case regular
        case light
        
        var fontWeight: Font.Weight {
            switch self {
                case .regular:
                    return .regular
                case .light:
                    return .light
                case .bold:
                    return .bold
            }
        }
    }
    
    public enum CallCenterTextWidth {
        case expanded
        case standard
        case compressed
    }
}
