//
//  File.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/25/26.
//

import Foundation

struct iOSButtonMetrics {
    let defaultWidth: CGFloat
    let defaultHeight: CGFloat
    let horizontalPadding: CGFloat
    let verticalPadding: CGFloat
    let iconSize: CGFloat
}

public enum iOSButtonSize {
    case small
    case medium
    case large
    case xLarge
    
    var textButton: iOSButtonMetrics {
        switch self {
        case .small:
            return iOSButtonMetrics(
                defaultWidth: 74,
                defaultHeight: 32,
                horizontalPadding: 12,
                verticalPadding: 8,
                iconSize: 16
            )
        case .medium:
            return iOSButtonMetrics(
                defaultWidth: 88,
                defaultHeight: 38,
                horizontalPadding: 16,
                verticalPadding: 8,
                iconSize: 20
            )
        case .large:
            return iOSButtonMetrics(
                defaultWidth: 110,
                defaultHeight: 50,
                horizontalPadding: 24,
                verticalPadding: 16,
                iconSize: 24
            )
        case .xLarge:
            return iOSButtonMetrics(
                defaultWidth: 133,
                defaultHeight: 66,
                horizontalPadding: 32,
                verticalPadding: 21,
                iconSize: 24
            )
        }
    }
    
    var textTypography: TypographyStyle {
        switch self {
        case .small: .subheadline.regular
        case .medium: .callout.regular
        case .large: .body.regular
        case .xLarge: .title3.regular
        }
    }
    
    var leadingIconSpacing: CGFloat {
        switch self {
        case .small: Spacing.x4
        case .medium, .large: Spacing.x8
        case .xLarge: Spacing.x10
        }
    }
    
    var loadingSize: LoadingIndicator.Size {
        switch self {
        case .small: .small
        case .medium: .medium
        case .large, .xLarge: .large
        }
    }
    
    var iconButton: iOSButtonMetrics {
        switch self {
        case .small:
            return iOSButtonMetrics(
                defaultWidth: 28,
                defaultHeight: 28,
                horizontalPadding: 4,
                verticalPadding: 4,
                iconSize: 12
            )
        case .medium:
            return iOSButtonMetrics(
                defaultWidth: 34,
                defaultHeight: 34,
                horizontalPadding: 8,
                verticalPadding: 8,
                iconSize: 16
            )
        case .large:
            return iOSButtonMetrics(
                defaultWidth: 50,
                defaultHeight: 50,
                horizontalPadding: 12,
                verticalPadding: 12,
                iconSize: 24
            )
        case .xLarge:
            return iOSButtonMetrics(
                defaultWidth: 66,
                defaultHeight: 66,
                horizontalPadding: 21,
                verticalPadding: 21,
                iconSize: 34
            )
        }
    }
}

public enum iOSButtonAppearance: String, CaseIterable {
    case filled
    case tinted
    case neutral
    case plain
    case accent
}

public enum iOSButtonState {
    case `default`, disabled, loading
}

public enum iOSButtonTone {
    case `default`, destructive
}

struct iOSButtonConfiguration {
    let appearance: iOSButtonAppearance
    let state: iOSButtonState
    let tone: iOSButtonTone
    
    var background: SemanticColorToken? {
        colors.background
    }
    
    var foreground: SemanticColorToken {
        colors.foreground
    }
    
    private var colors: (
        background: SemanticColorToken?,
        foreground: SemanticColorToken
    ) {
        if state == .disabled {
            return (
                .actionDisabled(.background),
                .actionDisabled(.foreground)
            )
        }
        
        switch(tone, appearance) {
        case (.default, .filled):
            return (.actionPrimary(.background), .label(.inverse))
        case (.default, .tinted):
            return (.actionSecondary(.background), .actionSecondary(.foreground))
        case (.default, .neutral):
            return (.fill(.secondary), .label(.secondary))
        case (.default, .plain):
            return (nil, .label(.secondary))
        case (.default, .accent):
            return (nil, .label(.brand))
            
        case (.destructive, .filled):
            return (.actionDestructive(.background), .actionDestructive(.foreground))
        case (.destructive, .tinted):
            return (.actionDestructive(.subtleBackground), .actionDestructive(.subtleForeground))
        case (.destructive, .neutral):
            return (.actionDestructive(.subtleBackground), .actionDestructive(.subtleForeground))
        case (.destructive, .plain):
            return (nil, .actionDestructive(.subtleForeground))
        case (.destructive, .accent):
            return (nil, .actionDestructive(.subtleForeground))
        }
    }
}
