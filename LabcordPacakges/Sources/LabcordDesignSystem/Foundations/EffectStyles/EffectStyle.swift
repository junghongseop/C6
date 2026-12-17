//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import SwiftUI

public struct EffectStyle: Sendable {
    public enum Level: Sendable {
        case soft, medium, strong
    }
    
    let blurLevel: Level
    
    public static let blur = BlurStyles()
    public static let shadow = ShadowStyle.shadow
}

public extension View {
    func effectStyle<Mask: View>(
        _ style: EffectStyle,
        mode: SemanticColorMode,
        @ViewBuilder mask: () -> Mask
    ) -> some View {
        modifier(BlurSurface(level: style.blurLevel, mode: mode, mask: mask()))
    }
    
    func effectStyle(
        _ style: ShadowStyle,
        mode: SemanticColorMode
    ) -> some View {
        shadow(
            color: style.color(for: mode),
            radius: style.radius,
            x: 0,
            y: style.y
        )
    }
}
