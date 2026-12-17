//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import SwiftUI

public extension TypographyStyle {
    static let largeTitle = variants(
        .largeTitle,
        size: 34,
        lineHeight: 41,
        letterSpacing: 0.4,
        emphasized: .bold
    )
    
    static let title1 = variants(
        .title,
        size: 28,
        lineHeight: 34,
        letterSpacing: 0.38,
        emphasized: .bold
    )
    
    static let title2 = variants(
        .title2,
        size: 22,
        lineHeight: 28,
        letterSpacing: -0.26,
        emphasized: .bold
    )
    
    static let title3 = variants(
        .title3,
        size: 20,
        lineHeight: 25,
        letterSpacing: -0.45,
        emphasized: .semibold
    )
    
    static let headline = RegularVariant(
        regular: Self(
            .headline,
            size: 17,
            lineHeight: 22,
            letterSpacing: -0.43,
            weight: .semibold
        )
    )
    
    static let body = variants(
        .body,
        size: 17,
        lineHeight: 22,
        letterSpacing: -0.43,
        emphasized: .semibold
    )
    
    static let callout = variants(
        .callout,
        size: 16,
        lineHeight: 21,
        letterSpacing: -0.31,
        emphasized: .semibold
    )
    
    static let subheadline = variants(
        .subheadline,
        size: 15,
        lineHeight: 20,
        letterSpacing: -0.23,
        emphasized: .semibold
    )
    
    static let footnote = variants(
        .footnote,
        size: 13,
        lineHeight: 18,
        letterSpacing: -0.08,
        emphasized: .semibold
    )
    
    static let caption1 = variants(
        .caption,
        size: 12,
        lineHeight: 16,
        letterSpacing: 0,
        emphasized: .semibold
    )
    
    static let caption2 = variants(
        .caption,
        size: 11,
        lineHeight: 13,
        letterSpacing: 0.06,
        emphasized: .semibold
    )
    
    private static func variants(
        _ textStyle: Font.TextStyle,
        size: CGFloat,
        lineHeight: CGFloat,
        letterSpacing: CGFloat,
        emphasized: Weight
    ) -> Variants {
        Variants(
            regular: Self(
                textStyle,
                size: size,
                lineHeight: lineHeight,
                letterSpacing: letterSpacing,
                weight: .regular
            ),
            emphasized: Self(
                textStyle,
                size: size,
                lineHeight: lineHeight,
                letterSpacing: letterSpacing,
                weight: emphasized
            )
        )
    }
}
