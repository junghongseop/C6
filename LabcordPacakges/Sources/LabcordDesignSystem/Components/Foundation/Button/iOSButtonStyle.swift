//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/25/26.
//

import SwiftUI

public struct iOSButton: View {
    private let size: iOSButtonSize
    private let settings: iOSButtonConfiguration
    private let width: CGFloat?
    private let label: String
    private let leadingIcon: IconStyle?
    private let action: () -> Void

    public init(
        size: iOSButtonSize,
        appearance: iOSButtonAppearance = .filled,
        state: iOSButtonState = .default,
        width: CGFloat? = nil,
        label: String,
        leadingIcon: IconStyle? = nil,
        action: @escaping () -> Void
    ) {
        self.size = size
        self.settings = iOSButtonConfiguration(
            appearance: appearance,
            state: state
        )
        self.width = width
        self.label = label
        self.leadingIcon = leadingIcon
        self.action = action
    }

    public var body: some View {
        let metrics = size.textButton

        return Button(action: action) {
            Group {
                if settings.state == .loading {
                    LoadingIndicator(
                        size.loadingSize,
                        color: settings.foreground
                    )
                } else {
                    HStack(spacing: size.leadingIconSpacing) {
                        if let leadingIcon {
                            Icon(leadingIcon(
                                size: metrics.iconSize,
                                color: settings.foreground
                            ))
                        }
                        
                        Text(label)
                            .typography(size.textTypography)
                    }
                }
                    
            }
            .padding(.horizontal, metrics.horizontalPadding)
            .padding(.vertical, metrics.verticalPadding)
            .frame(minHeight: metrics.defaultHeight)
            .frame(width: width)
            .modifier(iOSButtonSurface(settings: settings))
        }
        .iOSButtonInteraction(state: settings.state)
    }
}

private struct TextButtonPreview: View {
    let size: iOSButtonSize

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            ForEach(iOSButtonAppearance.allCases, id: \.self) { appearance in
                VStack(alignment: .leading, spacing: 8) {
                    Text(appearance.rawValue)
                        .font(.caption)

                    HStack(spacing: 3) {
                        iOSButton(
                            size: size,
                            appearance: appearance,
                            label: "버튼",
                            leadingIcon: .plus
                        ) {}
                        
                        iOSButton(
                            size: size,
                            appearance: appearance,
                            state: .disabled,
                            label: "버튼",
                            leadingIcon: .plus
                        ) {}

                        iOSButton(
                            size: size,
                            appearance: appearance,
                            state: .loading,
                            label: "버튼",
                            leadingIcon: .plus
                        ) {}
                    }
                }
            }
        }
        .padding()
    }
}

#Preview("텍스트 버튼 · Small") {
    TextButtonPreview(size: .small)
}

#Preview("텍스트 버튼 · Medium") {
    TextButtonPreview(size: .medium)
}

#Preview("텍스트 버튼 · Large") {
    TextButtonPreview(size: .large)
}

#Preview("텍스트 버튼 · XLarge") {
    TextButtonPreview(size: .xLarge)
}
