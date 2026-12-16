//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum TimerIdentityRole: Sendable {
        case timer01
        case timer02
        case timer03
        case timer04
        case timer05
    }
    
    static func timerIdentity(_ role: TimerIdentityRole) -> SemanticColorToken {
        switch role {
        case .timer01:
            SemanticColorToken(
                general: Color(.mint600),
                experiment: Color(.mint400)
            )
        case .timer02:
            SemanticColorToken(
                general: Color(.purple600),
                experiment: Color(.purple400)
            )
        case .timer03:
            SemanticColorToken(
                general: Color(.cyan600),
                experiment: Color(.cyan400)
            )
        case .timer04:
            SemanticColorToken(
                general: Color(.orange600),
                experiment: Color(.orange400)
            )
        case .timer05:
            SemanticColorToken(
                general: Color(.blue600),
                experiment: Color(.blue400)
            )
        }
    }
}
