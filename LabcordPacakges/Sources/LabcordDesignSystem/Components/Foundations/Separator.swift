//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/19/26.
//

import SwiftUI

public struct Separator: View {
    public enum Orientation {
        case horizontal
        case vertical
    }
    
    @Environment(\.semanticColorMode) private var mode
    
    private let orientation: Orientation
    
    public init(orientation: Orientation) {
        self.orientation = orientation
    }
    
    public var body: some View {
        Rectangle()
            .fill(Color.semantic(.border(.default), mode: mode))
            .frame(
                width: orientation == .vertical ? 1 : nil,
                height: orientation == .horizontal ? 1 : nil
            )
    }
}

#Preview {
    Separator(orientation: .horizontal)
    Separator(orientation: .vertical)
}
