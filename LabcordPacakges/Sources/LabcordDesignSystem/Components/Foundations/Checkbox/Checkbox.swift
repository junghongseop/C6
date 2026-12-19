//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/19/26.
//

import SwiftUI

public enum Checkbox {
    public enum Size {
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
        
        var iconSize: CGFloat {
            switch self {
            case .small: 12
            case .medium: 14
            case.large: 18
            }
        }
        
        var cornerRadius: CGFloat {
            switch self {
            case .small, .medium: Radius.xs
            case .large: Radius.sm
            }
        }
    }
    
    @MainActor
    public struct Styles {
        public var small: CheckboxStyle {
            CheckboxStyle(size: .small)
        }
        
        public var medium: CheckboxStyle {
            CheckboxStyle(size: .medium)
        }
        
        public var large: CheckboxStyle {
            CheckboxStyle(size: .large)
        }
    }
}

public extension ToggleStyle where Self == CheckboxStyle {
    static var checkboc: Checkbox.Styles {
        Checkbox.Styles()
    }
}

#Preview {
    @Previewable @State var small = false
    @Previewable @State var medium = false
    @Previewable @State var large = false
    
    HStack(spacing: 10) {
        Toggle("", isOn: $small)
            .toggleStyle(.checkboc.small)
        
        Toggle("", isOn: $medium)
            .toggleStyle(.checkboc.medium)
        
        Toggle("", isOn: $large)
            .toggleStyle(.checkboc.large)
    }
}
