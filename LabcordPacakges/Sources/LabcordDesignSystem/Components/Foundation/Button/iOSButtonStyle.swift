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
        width: CGFloat? = nil,
        label: String,
        leadingIcon: IconStyle? = nil,
        action: @escaping () -> Void
    ) {
        self.size = size
        self.settings = iOSButtonConfiguration(appearance: appearance)
        self.width = width
        self.label = label
        self.leadingIcon = leadingIcon
        self.action = action
    }

    public var body: some View {
        let metrics = size.textButton

        return Button(action: action) {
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
            .padding(.horizontal, metrics.horizontalPadding)
            .padding(.vertical, metrics.verticalPadding)
            .frame(minHeight: metrics.defaultHeight)
            .frame(width: width)
            .modifier(iOSButtonSurface(settings: settings))
        }
        .buttonStyle(.plain)
    }
}

#Preview("텍스트 버튼 · Small") {
    VStack(alignment: .leading, spacing: 16) {
        ForEach(iOSButtonAppearance.allCases, id: \.self) { appearance in
            HStack(spacing: 16) {
                Text(appearance.rawValue)
                    .frame(width: 72, alignment: .leading)

                iOSButton(
                    size: .small,
                    appearance: appearance,
                    label: "버튼"
                ) {}

                iOSButton(
                    size: .small,
                    appearance: appearance,
                    label: "버튼",
                    leadingIcon: .plus
                ) {}
            }
        }
    }
    .padding()
}
