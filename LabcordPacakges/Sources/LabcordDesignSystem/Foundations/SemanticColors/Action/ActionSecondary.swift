//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum ActionSecondaryRole: Sendable {
        case background
        case foreground
    }
    
    static func actionSecondary(_ role: ActionSecondaryRole) -> SemanticColorToken {
        switch role {
        case .background:
            SemanticColorToken(
                general: Color(.mintAlpha12),
                experiment: Color(.mintAlpha24)
            )
        case .foreground:
            SemanticColorToken(
                general: Color(.mint700),
                experiment: Color(.mint600)
            )
        }
    }
}
