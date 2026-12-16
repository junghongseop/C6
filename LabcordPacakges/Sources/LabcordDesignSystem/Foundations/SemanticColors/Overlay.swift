//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum OverlayRole: Sendable {
        case scrim
        case strong
    }
    
    static func overlay(_ role: OverlayRole) -> SemanticColorToken {
        switch role {
        case .scrim:
            SemanticColorToken(
                general: Color(.blackAlpha56),
                experiment: Color(.blackAlpha56)
            )
        case .strong:
            SemanticColorToken(
                general: Color(.blackAlpha72),
                experiment: Color(.blackAlpha72)
            )
        }
    }
}
