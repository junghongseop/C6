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
        tone: iOSButtonTone = .default,
        state: iOSButtonState = .default,
        width: CGFloat? = nil,
        label: String,
        leadingIcon: IconStyle? = nil,
        action: @escaping () -> Void
    ) {
        self.size = size
        self.settings = iOSButtonConfiguration(
            appearance: appearance,
            state: state,
            tone: tone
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
            .frame(width: width == .infinity ? nil : width)
            .frame(maxWidth: width == .infinity ? .infinity : nil)
            .modifier(iOSButtonSurface(settings: settings))
        }
        .iOSButtonInteraction(state: settings.state)
    }
}

private struct TextButtonPreview: View {
    let size: iOSButtonSize

    private let rows: [(title: String, state: iOSButtonState, icon: IconStyle?)] = [
        ("텍스트", .default, nil),
        ("아이콘 + 텍스트", .default, .plus),
        ("Disabled", .disabled, .plus),
        ("Loading", .loading, .plus)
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
                                iOSButton(
                                    size: size,
                                    appearance: appearance,
                                    tone: tone,
                                    state: row.state,
                                    label: "버튼",
                                    leadingIcon: row.icon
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
