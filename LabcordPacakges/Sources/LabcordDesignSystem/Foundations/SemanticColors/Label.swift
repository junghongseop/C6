//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum LabelRole: Sendable {
        case primary
        case secondary
        case tertiary
        case quaternary
        case disabled
        case inverse
        case light
        case dark
        case brand
    }
    
    static func label(_ role: LabelRole) -> SemanticColorToken {
        switch role {
        case .primary:
            SemanticColorToken(
                general: Color(.neutral950),
                experiment: Color(.neutral50)
            )
        case .secondary:
            SemanticColorToken(
                general: Color(.neutral700),
                experiment: Color(.whiteAlpha72)
            )
        case .tertiary:
            SemanticColorToken(
                general: Color(.neutral500),
                experiment: Color(.whiteAlpha56)
            )
        case .quaternary:
            SemanticColorToken(
                general: Color(.neutral300),
                experiment: Color(.whiteAlpha40)
            )
        case .disabled:
            SemanticColorToken(
                general: Color(.neutral300),
                experiment: Color(.whiteAlpha28)
            )
        case .inverse:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral950)
            )
        case .light:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral50)
            )
        case .dark:
            SemanticColorToken(
                general: Color(.neutral900),
                experiment: Color(.neutral800)
            )
        case .brand:
            SemanticColorToken(
                general: Color(.mint700),
                experiment: Color(.mint400)
            )
        }
    }
}
