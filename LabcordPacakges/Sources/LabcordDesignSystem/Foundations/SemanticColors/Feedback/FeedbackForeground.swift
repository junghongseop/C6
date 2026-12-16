//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum FeedbackForegroundRole: Sendable {
        case success
        case warning
        case error
        case info
    }
    
    static func feedbackForeground(_ role: FeedbackForegroundRole) -> SemanticColorToken {
        switch role {
        case .success:
            SemanticColorToken(
                general: Color(.greenLight),
                experiment: Color(.greenDark)
            )
        case .warning:
            SemanticColorToken(
                general: Color(.orangeLight),
                experiment: Color(.orangeDark)
            )
        case .error:
            SemanticColorToken(
                general: Color(.redLight),
                experiment: Color(.redDark)
            )
        case .info:
            SemanticColorToken(
                general: Color(.blueLight),
                experiment: Color(.blueDark)
            )
        }
    }
}
