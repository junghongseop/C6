//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum EffectShadowRole: Sendable {
        case soft
        case medium
        case strong
    }
    
    static func effectShadow(_ role: EffectShadowRole) -> SemanticColorToken {
        switch role {
        case .soft:
            SemanticColorToken(
                general: Color(.blackAlpha12),
                experiment: Color(.blackAlpha40)
            )
        case .medium:
            SemanticColorToken(
                general: Color(.blackAlpha16),
                experiment: Color(.blackAlpha56)
            )
        case .strong:
            SemanticColorToken(
                general: Color(.blackAlpha24),
                experiment: Color(.blackAlpha72)
            )
        }
    }
}
