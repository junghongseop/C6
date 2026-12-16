//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum TimerRole: Sendable {
        case background
        case foreground
    }
    
    static func timer(_ role: TimerRole) -> SemanticColorToken {
        switch role {
        case .background:
            SemanticColorToken(
                general: Color(.orange700Alpha24),
                experiment: Color(.orange700Alpha24)
            )
        case .foreground:
            SemanticColorToken(
                general: Color(.orange700),
                experiment: Color(.orange500)
            )
        }
    }
}
