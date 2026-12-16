//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum FeedbackOnStrongRole: Sendable {
        case success
        case warning
        case error
        case info
    }
    
    static func feedbackOnStrong(_ role: FeedbackOnStrongRole) -> SemanticColorToken {
        switch role {
        case .success:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral0)
            )
        case .warning:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral0)
            )
        case .error:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral0)
            )
        case .info:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral0)
            )
        }
    }
}
