//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum FeedbackSubtleRole: Sendable {
        case success
        case warning
        case error
        case info
    }
    
    static func feedbackSubtle(_ role: FeedbackSubtleRole) -> SemanticColorToken {
        switch role {
        case .success:
            SemanticColorToken(
                general: Color(.greenLightAlpha16),
                experiment: Color(.greenDarkAlpha16)
            )
        case .warning:
            SemanticColorToken(
                general: Color(.orangeLightAlpha16),
                experiment: Color(.orangeDarkAlpha16)
            )
        case .error:
            SemanticColorToken(
                general: Color(.redLightAlpha16),
                experiment: Color(.redDarkAlpha16)
            )
        case .info:
            SemanticColorToken(
                general: Color(.blueLightAlpha16),
                experiment: Color(.blueDarkAlpha16)
            )
        }
    }
}
