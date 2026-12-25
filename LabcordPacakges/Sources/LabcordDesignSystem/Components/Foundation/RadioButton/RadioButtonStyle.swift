//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/19/26.
//

import SwiftUI

public struct RadioButtonStyle: View {
    @Environment(\.semanticColorMode) private var mode
    
    let size: RadioButtonSize
    let isSelected: Bool
    
   public var body: some View {
        Group {
            if isSelected {
                Circle()
                    .fill(
                        Color.semantic(.fill(.primaryBrand), mode: mode)
                    )
                    .overlay {
                        Circle()
                            .fill(
                                Color.semantic(.label(.inverse), mode: mode)
                            )
                            .frame(
                                width: size.dotSize,
                                height: size.dotSize
                            )
                    }
            } else {
                Circle()
                    .strokeBorder(
                        Color.semantic(.border(.default), mode: mode),
                        lineWidth: 1.5
                    )
            }
        }
        .frame(width: size.dimension, height: size.dimension)
    }
}
