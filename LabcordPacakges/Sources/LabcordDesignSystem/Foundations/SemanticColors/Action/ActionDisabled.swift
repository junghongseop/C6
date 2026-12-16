//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum ActionDisabledRole: Sendable {
        case background
        case foreground
    }
    
    static func actionDisabled(_ role: ActionDisabledRole) -> SemanticColorToken {
        switch role {
        case .background:
            SemanticColorToken(
                general: Color(.blackAlpha08),
                experiment: Color(.whiteAlpha08)
            )
        case .foreground:
            SemanticColorToken(
                general: Color(.neutral300),
                experiment: Color(.whiteAlpha40)
            )
        }
    }
}
