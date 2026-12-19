//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/19/26.
//

import SwiftUI

public enum RadioButtonSize {
    case small
    case medium
    case large
    
    var dimension: CGFloat {
        switch self {
        case .small: 16
        case .medium: 24
        case .large: 32
        }
    }
    
    var dotSize: CGFloat {
        switch self {
        case .small: 6
        case .medium: 10
        case.large: 12
        }
    }
}
    
public struct RadioButton<Selection: Equatable>: View {
    @Binding private var selection: Selection
    
    private let value: Selection
    private let size: RadioButtonSize
    
    public init(
        _ size: RadioButtonSize,
        value: Selection,
        selection: Binding<Selection>
    ) {
        self.size = size
        self.value = value
        self._selection = selection
    }
    
    private var isSelected: Bool {
        selection == value
    }
    
    public var body: some View {
        Button {
            selection = value
        } label: {
            RadioButtonStyle(
                size: size,
                isSelected: isSelected
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable @State var selection = 1
    
    HStack(spacing: 10) {
        RadioButton(.small, value: 1, selection: $selection)
        RadioButton(.medium, value: 2, selection: $selection)
        RadioButton(.large, value: 3, selection: $selection)
    }
}

