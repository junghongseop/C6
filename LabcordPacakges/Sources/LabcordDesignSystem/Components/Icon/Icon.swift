//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/18/26.
//

import SwiftUI

public struct IconStyle: Sendable {
    let iconImage: Image
    var size: CGFloat = 24
    var color: SemanticColorToken = .label(.primary)
    
    public func callAsFunction(
        size: CGFloat = 24,
        color: SemanticColorToken = .label(.primary)
    ) -> Self {
        Self(
            iconImage: iconImage,
            size: size,
            color: color
        )
    }
}

public struct Icon: View {
    @Environment(\.semanticColorMode) private var mode
    
    private let style: IconStyle
    
    public init(_ style: IconStyle) {
        self.style = style
    }
    
    public var body: some View {
        style.iconImage
            .resizable()
            .scaledToFit()
            .frame(width: style.size, height: style.size)
            .foregroundStyle(Color.semantic(style.color, mode: mode))
    }
}
