//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum FeedbackStrongRole: Sendable {
        case success
        case warning
        case error
        case info
    }
    
    static func feedbackStrong(_ role: FeedbackStrongRole) -> SemanticColorToken {
        switch role {
        case .success:
            SemanticColorToken(
                general: Color(.green800),
                experiment: Color(.green800)
            )
        case .warning:
            SemanticColorToken(
                general: Color(.orange800),
                experiment: Color(.orange800)
            )
        case .error:
            SemanticColorToken(
                general: Color(.red800),
                experiment: Color(.red800)
            )
        case .info:
            SemanticColorToken(
                general: Color(.blue800),
                experiment: Color(.blue800)
            )
        }
    }
}
