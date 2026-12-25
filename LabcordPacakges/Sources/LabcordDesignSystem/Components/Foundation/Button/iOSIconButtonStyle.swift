//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/25/26.
//

import SwiftUI

import SwiftUI

public struct iOSIconButton: View {
    private let size: iOSButtonSize
    private let settings: iOSButtonConfiguration
    private let width: CGFloat?
    private let iconName: IconStyle
    private let action: () -> Void

    public init(
        size: iOSButtonSize,
        appearance: iOSButtonAppearance = .filled,
        width: CGFloat? = nil,
        iconName: IconStyle,
        action: @escaping () -> Void
    ) {
        self.size = size
        self.settings = iOSButtonConfiguration(appearance: appearance)
        self.width = width
        self.iconName = iconName
        self.action = action
    }

    public var body: some View {
        let metrics = size.iconButton

        return Button(action: action) {
            Icon(iconName(
                size: metrics.iconSize,
                color: settings.foreground
            ))
            .frame(
                width: width ?? metrics.defaultWidth,
                height: metrics.defaultHeight
            )
            .modifier(iOSButtonSurface(settings: settings))
        }
        .buttonStyle(.plain)
    }
}

#Preview("아이콘 버튼 · Appearance와 크기 비교") {
    VStack(alignment: .leading, spacing: 16) {
        ForEach(iOSButtonAppearance.allCases, id: \.self) { appearance in
            HStack(spacing: 12) {
                Text(appearance.rawValue)
                    .frame(width: 72, alignment: .leading)

                iOSIconButton(
                    size: .small,
                    appearance: appearance,
                    iconName: .caretLeft
                ) {}

                iOSIconButton(
                    size: .medium,
                    appearance: appearance,
                    iconName: .caretLeft
                ) {}

                iOSIconButton(
                    size: .large,
                    appearance: appearance,
                    iconName: .caretLeft
                ) {}

                iOSIconButton(
                    size: .xLarge,
                    appearance: appearance,
                    iconName: .caretLeft
                ) {}
            }
        }
    }
    .padding()
}
