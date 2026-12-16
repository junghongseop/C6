//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum BorderRole: Sendable {
        case `default`
        case strong
        case focused
    }
    
    static func border(_ role: BorderRole) -> SemanticColorToken {
        switch role {
        case .default:
            SemanticColorToken(
                general: Color(.blackAlpha16),
                experiment: Color(.whiteAlpha12)
            )
        case .strong:
            SemanticColorToken(
                general: Color(.blackAlpha24),
                experiment: Color(.whiteAlpha24)
            )
        case .focused:
            SemanticColorToken(
                general: Color(.mint600),
                experiment: Color(.mint500)
            )
        }
    }
}
