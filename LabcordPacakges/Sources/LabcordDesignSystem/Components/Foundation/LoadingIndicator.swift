//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/19/26.
//

import SwiftUI

public struct LoadingIndicator: View {
    public enum Size {
        case small
        case medium
        case large
        
        var dotSize: CGFloat {
            switch self {
            case .small: 3
            case .medium: 4
            case .large: 5
            }
        }
        
        var dimension: CGFloat {
            switch self {
            case .small: 16
            case .medium: 20
            case .large: 24
            }
        }
    }
    
    @Environment(\.semanticColorMode) private var mode
    @State private var activeIndex = 0
    
    private let size: Size
    private let color: SemanticColorToken?
    
    public init(_ size: Size, color: SemanticColorToken? = nil) {
        self.size = size
        self.color = color
    }
    
    public var body: some View {
        HStack(spacing: activeIndex == 1 ? 2 : 1) {
            ForEach(0..<3, id: \.self) { index in
                let isActive = activeIndex == index
                let diameter = size.dotSize + (isActive ? 2 : 0)
                let dotColor = color ?? .label(isActive ? .primary : .tertiary)
                
                Circle()
                    .fill(Color.semantic(dotColor, mode: mode))
                    .frame(width: diameter, height: diameter)
            }
        }
        .frame(width: size.dimension, height: size.dimension)
        .task {
            while !Task.isCancelled {
                do {
                    try await Task.sleep(for: .milliseconds(450))
                } catch {
                    break
                }
                
                withAnimation(.easeOut(duration: 0.2)) {
                    activeIndex = (activeIndex + 1) % 3
                }
            }
        }
    }
}

#Preview {
    LoadingIndicator(.large)
}
