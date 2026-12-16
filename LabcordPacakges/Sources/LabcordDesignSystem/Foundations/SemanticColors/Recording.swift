//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public extension SemanticColorToken {
    enum RecordingRole: Sendable {
        case active
        case subtle
        case onActive
    }
    
    static func recording(_ role: RecordingRole) -> SemanticColorToken {
        switch role {
        case .active:
            SemanticColorToken(
                general: Color(.redLight),
                experiment: Color(.redDark)
            )
        case .subtle:
            SemanticColorToken(
                general: Color(.redLightAlpha16),
                experiment: Color(.redDarkAlpha16)
            )
        case .onActive:
            SemanticColorToken(
                general: Color(.neutral0),
                experiment: Color(.neutral0)
            )
        }
    }
}
