import Foundation
import SwiftUI

public extension Text {
    /// Applies a style in a *button style* way
    func textStyle<Style: ViewModifier>(_ style: Style) -> some View {
        ModifiedContent(content: self, modifier: style)
    }
    
    func textStyle(_ kind: CallCenterTextStyle.CalleCenterTextKind) -> some View {
        let textModifier = CallCenterTextStyle(kind)
        
        return ModifiedContent(content: self, modifier: textModifier)
    }
    
    func textStyle(size: CallCenterTextStyle.CallCenterTextSize = .regular, weight: CallCenterTextStyle.CallCenterTextWeight = .regular, width: CallCenterTextStyle.CallCenterTextWidth = .standard) -> some View {
        let textModifier = CallCenterTextStyle(size, weight: weight, width: width)
        
        return ModifiedContent(content: self, modifier: textModifier)
    }
}
