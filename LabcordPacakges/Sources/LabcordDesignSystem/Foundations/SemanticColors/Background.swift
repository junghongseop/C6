//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum BackgroundRole: Sendable {
        case primary
        case secondary
        case tertiary
    }
    
    static func background(_ role: BackgroundRole) -> SemanticColorToken {
        switch role {
        case .primary:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral950)
            )
        case .secondary:
            SemanticColorToken(
                general: Color(.neutral50),
                experiment: Color(.neutral900)
            )
        case .tertiary:
            SemanticColorToken(
                general: Color(.neutral100),
                experiment: Color(.neutral800)
            )
        }
    }
}
