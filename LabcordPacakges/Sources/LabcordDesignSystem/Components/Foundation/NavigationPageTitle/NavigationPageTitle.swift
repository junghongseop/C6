//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 1/1/27.
//

import SwiftUI

public struct NavigationPageTitle: View {
    @Environment(\.dismiss) private var dismiss
    
    let content: String
    let showBackButton: Bool
    
    public init(content: String, showBackButton: Bool) {
        self.content = content
        self.showBackButton = showBackButton
    }

    public var body: some View {
        HStack {
            if showBackButton {
                iOSIconButton(
                    size: .large,
                    appearance: .plain,
                    iconName: .caretLeft,
                    action: { dismiss() }
                )
            }

            Spacer()

            Text(content)
                .typography(.headline.regular)
                .foregroundStyle(.semantic(.label(.primary)))
            
            Spacer()
            
            if showBackButton {
                Rectangle()
                    .foregroundStyle(.clear)
                    .frame(width: 50, height: 50)
            }
        }
        .padding(.horizontal, Spacing.x16)
        .frame(height: 50)
    }
}

#Preview {
    NavigationPageTitle(content: "실험 등록", showBackButton: true)
    
    NavigationPageTitle(content: "실험 등록", showBackButton: false)
}
