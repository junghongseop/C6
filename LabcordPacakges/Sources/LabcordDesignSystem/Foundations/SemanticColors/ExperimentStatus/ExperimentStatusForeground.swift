//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum ExperimentStatusForegroundRole: Sendable {
        case ready
        case inProgress
        case paused
        case completed
    }
    
    static func experimentStatusForeground(_ role: ExperimentStatusForegroundRole) -> SemanticColorToken {
        switch role {
        case .ready:
            SemanticColorToken(
                general: Color(.neutral700),
                experiment: Color(.neutral300)
            )
        case .inProgress:
            SemanticColorToken(
                general: Color(.mint700),
                experiment: Color(.mint400)
            )
        case .paused:
            SemanticColorToken(
                general: Color(.purple700),
                experiment: Color(.purple300)
            )
        case .completed:
            SemanticColorToken(
                general: Color(.cyan700),
                experiment: Color(.cyan300)
            )
        }
    }
}
