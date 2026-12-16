//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum GroupedBackgroundRole: Sendable {
        case primary
        case secondary
        case tertiary
    }
    
    static func groupedBackground(_ role: GroupedBackgroundRole) -> SemanticColorToken {
        switch role {
        case .primary:
            SemanticColorToken(
                general: Color(.neutral50),
                experiment: Color(.neutral800)
            )
        case .secondary:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral800)
            )
        case .tertiary:
            SemanticColorToken(
                general: Color(.neutral200),
                experiment: Color(.neutral700)
            )
        }
    }
}
