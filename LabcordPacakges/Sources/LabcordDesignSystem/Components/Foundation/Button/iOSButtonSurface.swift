//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/25/26.
//

import SwiftUI

struct iOSButtonSurface: ViewModifier {
    @Environment(\.semanticColorMode) private var mode

    let settings: iOSButtonConfiguration

    @ViewBuilder
    func body(content: Content) -> some View {
        let label = content
            .foregroundStyle(Color.semantic(settings.foreground, mode: mode))

        if let background = settings.background {
            label
                .background(
                    Color.semantic(background, mode: mode),
                    in: Capsule()
                )
                .background {
                    if settings.appearance == .neutral && settings.state != .disabled {
                        Capsule()
                            .fill(.regularMaterial)
                    }
                }
                .contentShape(Capsule())
        } else {
            label
                .contentShape(Rectangle())
        }
    }
}

private struct InactiveButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}

extension Button {
    @MainActor
    @ViewBuilder
    func iOSButtonInteraction(state: iOSButtonState) -> some View {
        if state == .default {
            self.buttonStyle(.plain)
        } else {
            self.buttonStyle(InactiveButtonStyle())
                .disabled(true)
        }
    }
}
