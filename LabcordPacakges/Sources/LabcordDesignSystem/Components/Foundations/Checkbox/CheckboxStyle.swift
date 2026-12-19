//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/19/26.
//

import SwiftUI

public struct CheckboxStyle: ToggleStyle {
    @Environment(\.semanticColorMode) private var mode
    
    let size: Checkbox.Size
    
    public func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            Group {
                if configuration.isOn {
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .fill(Color.semantic(.fill(.primaryBrand), mode: mode))
                        .overlay {
                            Icon(.checkBold(
                                size: size.iconSize,
                                color: .label(.inverse)
                            ))
                        }
                } else {
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .strokeBorder(
                            Color.semantic(.border(.default), mode: mode),
                            lineWidth: 1.5
                        )
                }
            }
            .frame(width: size.dimension, height: size.dimension)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
