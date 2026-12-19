//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum SeparatorRole: Sendable {
        case `default`
        case opaque
        case strong
    }
    
    static func separator(_ role: SeparatorRole) -> SemanticColorToken {
        switch role {
        case .default:
            SemanticColorToken(
                general: Color(.blackAlpha16),
                experiment: Color(.whiteAlpha16)
            )
        case .opaque:
            SemanticColorToken(
                general: Color(.neutral200),
                experiment: Color(.neutral700)
            )
        case .strong:
            SemanticColorToken(
                general: Color(.blackAlpha24),
                experiment: Color(.whiteAlpha24)
            )
        }
    }
}
