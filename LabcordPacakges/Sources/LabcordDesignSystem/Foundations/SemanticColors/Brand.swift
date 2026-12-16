//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum BrandRole: Sendable {
        case primary
        case secondary
        case tertiary
        case onPrimary
        case subtle
        case onSubtle
        case border
    }
    
    static func brand(_ role: BrandRole) -> SemanticColorToken {
        switch role {
        case .primary:
            SemanticColorToken(
                general: Color(.mint600),
                experiment: Color(.mint600)
            )
        case .secondary:
            SemanticColorToken(
                general: Color(.mint400),
                experiment: Color(.mint400)
            )
        case .tertiary:
            SemanticColorToken(
                general: Color(.mint800),
                experiment: Color(.mint700)
            )
        case .onPrimary:
            SemanticColorToken(
                general: Color(.neutral1000),
                experiment: Color(.neutral950)
            )
        case .subtle:
            SemanticColorToken(
                general: Color(.mintAlpha12),
                experiment: Color(.mintAlpha24)
            )
        case .onSubtle:
            SemanticColorToken(
                general: Color(.mint700),
                experiment: Color(.mint600)
            )
        case .border:
            SemanticColorToken(
                general: Color(.mint600),
                experiment: Color(.mint500)
            )
        }
    }
}
