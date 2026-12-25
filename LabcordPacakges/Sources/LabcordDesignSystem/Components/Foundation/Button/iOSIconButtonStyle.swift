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
        state: iOSButtonState = .default,
        width: CGFloat? = nil,
        iconName: IconStyle,
        action: @escaping () -> Void
    ) {
        self.size = size
        self.settings = iOSButtonConfiguration(
            appearance: appearance,
            state: state
        )
        self.width = width
        self.iconName = iconName
        self.action = action
    }

    public var body: some View {
        let metrics = size.iconButton
        let icon: IconStyle = settings.state == .loading ? .dotsThreeOutline : iconName

        return Button(action: action) {
            Icon(icon(
                size: metrics.iconSize,
                color: settings.foreground
            ))
            .frame(
                width: width ?? metrics.defaultWidth,
                height: metrics.defaultHeight
            )
            .modifier(iOSButtonSurface(settings: settings))
        }
        .iOSButtonInteraction(state: settings.state)
    }
}

private struct IconButtonPreview: View {
    let size: iOSButtonSize

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            ForEach(iOSButtonAppearance.allCases, id: \.self) { appearance in
                HStack(spacing: 16) {
                    Text(appearance.rawValue)
                        .font(.caption)
                        .frame(width: 72, alignment: .leading)

                    iOSIconButton(
                        size: size,
                        appearance: appearance,
                        iconName: .caretLeft
                    ) {}
                    
                    iOSIconButton(
                        size: size,
                        appearance: appearance,
                        state: .disabled,
                        iconName: .caretLeft
                    ) {}

                    iOSIconButton(
                        size: size,
                        appearance: appearance,
                        state: .loading,
                        iconName: .caretLeft
                    ) {}
                }
            }
        }
        .padding()
    }
}

#Preview("아이콘 버튼 · Small") {
    IconButtonPreview(size: .small)
}

#Preview("아이콘 버튼 · Medium") {
    IconButtonPreview(size: .medium)
}

#Preview("아이콘 버튼 · Large") {
    IconButtonPreview(size: .large)
}

#Preview("아이콘 버튼 · XLarge") {
    IconButtonPreview(size: .xLarge)
}
