//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/24/26.
//

import SwiftUI

public struct PageControl: View {
    @Environment(\.semanticColorMode) private var inheritedMode
    
    private let selectedIndex: Int
    private let dotCount: Int
    private let mode: SemanticColorMode?
    
    public init(
        dotCount: Int,
        selectedIndex: Int,
        mode: SemanticColorMode? = nil
    ) {
        self.dotCount = max(0, dotCount)
        self.selectedIndex = selectedIndex
        self.mode = mode
    }
    
    public var body: some View {
        if dotCount > 0 {
            HStack(spacing: 8) {
                ForEach(0..<dotCount, id: \.self) { index in
                    let diameter = dotSize(for: index)
                    
                    Circle()
                        .fill(
                            Color.semantic(
                                .label(index == selectedIndex ? .primary : .quaternary),
                                mode: mode ?? inheritedMode
                            )
                        )
                        .frame(width: diameter, height: diameter)
                }
            }
            .frame(height: dotCount >= 3 ? 8 : 6)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
            .transaction { $0.animation = nil }
        }
    }
    
    private func dotSize(for index: Int) -> CGFloat {
        let isEndIndex = index == 0 || index == dotCount - 1
        
        return dotCount >= 3 && index == selectedIndex && isEndIndex ? 8 : 6
    }
}

#Preview {
    VStack {
        PageControl(dotCount: 3, selectedIndex: 0)
    }
}
