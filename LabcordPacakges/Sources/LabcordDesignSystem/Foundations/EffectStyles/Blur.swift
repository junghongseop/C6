//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import SwiftUI

public extension EffectStyle {
    struct BlurStyles: Sendable {
        public var soft: EffectStyle { EffectStyle(blurLevel: .soft) }
        public var medium: EffectStyle { EffectStyle(blurLevel: .medium) }
        public var strong: EffectStyle { EffectStyle(blurLevel: .strong) }
    }
}

struct BlurSurface<Mask: View>: ViewModifier {
    let level: EffectStyle.Level
    let mode: SemanticColorMode
    let mask: Mask
    
    private var radius: CGFloat {
        switch (level, mode) {
        case (.soft, .general): 8
        case (.soft, .experiment): 12
        case (.medium, .general): 16
        case (.medium, .experiment), (.strong, .general): 24
        case (.strong, .experiment): 40
        }
    }
    
    private var tint: Color {
        switch mode {
        case .general: Color(.whiteAlpha38)
        case .experiment: Color(.whiteAlpha12)
        }
    }
    
    func body(content: Content) -> some View {
        content
            .overlay {
                content
                    .compositingGroup()
                    .blur(radius: radius, opaque: true)
                    .overlay { tint }
                    .compositingGroup()
                    .mask { mask }
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
            }
    }
}
