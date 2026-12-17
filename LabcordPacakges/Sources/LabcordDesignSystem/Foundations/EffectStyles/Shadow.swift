//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import SwiftUI

public struct ShadowStyle: Sendable {
    let role: SemanticColorToken.EffectShadowRole
    let radius: CGFloat
    let y: CGFloat

    public static let shadow = Presets()

    func color(for mode: SemanticColorMode) -> Color {
        Color.semantic(.effectShadow(role), mode: mode)
    }

    public struct Presets: Sendable {
        public let soft = ShadowStyle(role: .soft, radius: 8, y: 2)
        public let medium = ShadowStyle(role: .medium, radius: 20, y: 6)
        public let strong = ShadowStyle(role: .strong, radius: 36, y: 12)
    }
}
