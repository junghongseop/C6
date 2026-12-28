//
//  SemanticColors.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/16/26.
//

import SwiftUI

public enum SemanticColorMode: Sendable {
    case general
    case experiment
}

public extension EnvironmentValues {
    @Entry var semanticColorMode: SemanticColorMode = .general
}

public struct SemanticColorToken: Sendable {
    let general: Color
    let experiment: Color
}

public extension Color {
    static func semantic(
        _ token: SemanticColorToken,
        mode: SemanticColorMode
    ) -> Color {
        switch mode {
        case .general:
            token.general
        case .experiment:
            token.experiment
        }
    }
}

public struct SemanticColorStyle: ShapeStyle {
    let token: SemanticColorToken
    let mode: SemanticColorMode?
    
    public func resolve(in environment: EnvironmentValues) -> Color {
        Color.semantic(token, mode: mode ?? environment.semanticColorMode)
    }
}

public extension ShapeStyle where Self == SemanticColorStyle {
    static func semantic(
        _ token: SemanticColorToken,
        mode: SemanticColorMode? = nil
    ) -> Self {
        Self(token: token, mode: mode)
    }
}
