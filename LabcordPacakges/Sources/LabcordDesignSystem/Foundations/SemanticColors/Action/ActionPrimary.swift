//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum ActionPrimaryRole: Sendable {
        case background
        case foreground
    }
    
    static func actionPrimary(_ role: ActionPrimaryRole) -> SemanticColorToken {
        switch role {
        case .background:
            SemanticColorToken(
                general: Color(.mint600),
                experiment: Color(.mint600)
            )
        case .foreground:
            SemanticColorToken(
                general: Color(.neutral1000),
                experiment: Color(.neutral0)
            )
        }
    }
}
