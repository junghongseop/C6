//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum ActionDestructiveRole: Sendable {
        case background
        case foreground
        case subtleBackground
        case subtleForeground
    }
    
    static func actionDestructive(_ role: ActionDestructiveRole) -> SemanticColorToken {
        switch role {
        case .background:
            SemanticColorToken(
                general: Color(.redLight),
                experiment: Color(.redDark)
            )
        case .foreground:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral0)
            )
        case .subtleBackground:
            SemanticColorToken(
                general: Color(.redLightAlpha16),
                experiment: Color(.redDarkAlpha16)
            )
        case .subtleForeground:
            SemanticColorToken(
                general: Color(.redLight),
                experiment: Color(.redDark)
            )
        }
    }
}
