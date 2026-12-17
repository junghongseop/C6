//
//  Typography.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import SwiftUI

public struct TypographyStyle: Sendable {
    public struct Variants: Sendable {
        public let regular: TypographyStyle
        public let emphasized: TypographyStyle
    }
    
    public struct RegularVariant: Sendable {
        public let regular: TypographyStyle
    }
    
    enum Weight: Sendable {
        case regular
        case semibold
        case bold
        
        var postScriptName: String {
            switch self {
            case .regular: "PretendardVariable-Regular"
            case .semibold: "PretendardVariable-SemiBold"
            case .bold: "PretendardVariable-Bold"
            }
        }
    }
    
    let font: Font
    let lineHeight: AttributedString.LineHeight
    let letterSpacing: CGFloat
    
    init(
        _ textStyle: Font.TextStyle,
        size: CGFloat,
        lineHeight: CGFloat,
        letterSpacing: CGFloat,
        weight: Weight
    ) {
        self.font = .custom(weight.postScriptName, size: size, relativeTo: textStyle)
        self.lineHeight = .multiple(factor: lineHeight / size)
        self.letterSpacing = letterSpacing
    }
}

public extension Text {
    func typography(_ style: TypographyStyle) -> some View {
        modifier(TypographyModifier(style: style))
    }
}

private struct TypographyModifier: ViewModifier {
    let style: TypographyStyle
    
    func body(content: Content) -> some View {
        content
            .font(style.font)
            .lineHeight(style.lineHeight)
            .tracking(style.letterSpacing)
    }
}
