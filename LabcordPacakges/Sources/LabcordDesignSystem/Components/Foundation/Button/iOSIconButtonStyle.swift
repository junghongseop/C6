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
        tone: iOSButtonTone = .default,
        width: CGFloat? = nil,
        iconName: IconStyle,
        action: @escaping () -> Void
    ) {
        self.size = size
        self.settings = iOSButtonConfiguration(
            appearance: appearance,
            state: state,
            tone: tone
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

    private let rows: [(title: String, state: iOSButtonState)] = [
        ("Default", .default),
        ("Disabled", .disabled),
        ("Loading", .loading)
    ]

    var body: some View {
        ScrollView([.horizontal, .vertical]) {
            Grid(horizontalSpacing: 16, verticalSpacing: 12) {
                GridRow {
                    Text("상태")
                    Text("Default")
                    Text("Destructive")
                }
                .font(.caption.bold())

                ForEach(iOSButtonAppearance.allCases, id: \.self) { appearance in
                    Text(appearance.rawValue)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .gridCellColumns(3)

                    ForEach(rows, id: \.title) { row in
                        GridRow {
                            Text(row.title)
                                .font(.caption)
                                .gridColumnAlignment(.leading)

                            ForEach([iOSButtonTone.default, .destructive], id: \.self) { tone in
                                iOSIconButton(
                                    size: size,
                                    appearance: appearance,
                                    state: row.state,
                                    tone: tone,
                                    iconName: .caretLeft
                                ) {}
                            }
                        }
                    }
                }
            }
            .padding()
        }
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
