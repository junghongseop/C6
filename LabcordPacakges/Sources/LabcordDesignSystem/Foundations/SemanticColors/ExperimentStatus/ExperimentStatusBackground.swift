//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum ExperimentStatusBackgroundRole: Sendable {
        case ready
        case inProgress
        case paused
        case completed
    }
    
    static func experimentStatusBackground(_ role: ExperimentStatusBackgroundRole) -> SemanticColorToken {
        switch role {
        case .ready:
            SemanticColorToken(
                general: Color(.neutral100),
                experiment: Color(.neutral800)
            )
        case .inProgress:
            SemanticColorToken(
                general: Color(.mint50),
                experiment: Color(.mint900)
            )
        case .paused:
            SemanticColorToken(
                general: Color(.purple50),
                experiment: Color(.purple900)
            )
        case .completed:
            SemanticColorToken(
                general: Color(.cyan50),
                experiment: Color(.cyan900)
            )
        }
    }
}
