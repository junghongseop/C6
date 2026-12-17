//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum FillRole: Sendable {
        case primary
        case primaryBrand
        case secondary
        case tertiary
        case quaternary
        case light
        case dark
        case inverse
        case selected
        case disabled
        
    }
    
    static func fill(_ role: FillRole) -> SemanticColorToken {
        switch role {
        case .primary:
            SemanticColorToken(
                general: Color(.blackAlpha04),
                experiment: Color(.whiteAlpha12)
            )
        case .primaryBrand:
            SemanticColorToken(
                general: Color(.mint600),
                experiment: Color(.mint600)
            )
        case .secondary:
            SemanticColorToken(
                general: Color(.blackAlpha08),
                experiment: Color(.whiteAlpha24)
            )
        case .tertiary:
            SemanticColorToken(
                general: Color(.blackAlpha12),
                experiment: Color(.whiteAlpha40)
            )
        case .quaternary:
            SemanticColorToken(
                general: Color(.blackAlpha16),
                experiment: Color(.whiteAlpha56)
            )
        case .light:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral50)
            )
        case .dark:
            SemanticColorToken(
                general: Color(.blackAlpha72),
                experiment: Color(.blackAlpha80)
            )
        case .inverse:
            SemanticColorToken(
                general: Color(.blackAlpha56),
                experiment: Color(.whiteAlpha64)
            )
        case .selected:
            SemanticColorToken(
                general: Color(.mintAlpha12),
                experiment: Color(.mintAlpha24)
            )
        case .disabled:
            SemanticColorToken(
                general: Color(.blackAlpha08),
                experiment: Color(.whiteAlpha16)
            )
        }
    }
}
