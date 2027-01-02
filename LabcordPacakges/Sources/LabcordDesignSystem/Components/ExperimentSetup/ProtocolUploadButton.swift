//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 1/1/27.
//

import SwiftUI

public struct ProtocolUploadButton: View {
    public enum State {
        case `default`
        case selected
        case disabled
    }
    
    @Binding private var state: State
    private let title: String
    private let description: String?
    private let action: () -> Void
    
    public init(
        state: Binding<State>,
        title: String,
        description: String? = nil,
        action: @escaping () -> Void
    ) {
        self._state = state
        self.title = title
        self.description = description
        self.action = action
    }
    
    private var background: SemanticColorToken? {
        switch state {
        case .default: nil
        case .selected: .fill(.selected)
        case .disabled: .fill(.disabled)
        }
    }
    
    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: Radius.sm)
        
        return Button {
            switch state {
            case .default: state = .selected
            case .selected: state = .default
            case .disabled: return
            }
            
            action()
        } label: {
            VStack(alignment: .leading, spacing: Spacing.x4) {
                Text(title)
                    .typography(.callout.emphasized)
                
                if let description {
                    Text(description)
                        .typography(.subheadline.regular)
                }
            }
            .multilineTextAlignment(.leading)
            .foregroundStyle(
                .semantic(state == .disabled ? .label(.disabled) : .label(.primary))
            )
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Spacing.x16)
            .background {
                if let background {
                    shape.fill(.semantic(background))
                }
            }
            .overlay {
                if state != .disabled {
                    shape.strokeBorder(
                        .semantic(.border(state == .selected ? .focused : .default)),
                        lineWidth: 1
                    )
                }
            }
            .contentShape(shape)
        }
        .iOSButtonInteraction(state: state == .disabled ? .disabled : .default)
    }
}

#Preview {
    @Previewable @State var state: ProtocolUploadButton.State = .default
    let description = "pdf, xlsx, docx 파일을 업로드해 주세요\n용량 제한: 최대 1GB"

    VStack(spacing: Spacing.x20) {
        ProtocolUploadButton(
            state: $state,
            title: "파일",
            description: description
        ){}

        ProtocolUploadButton(
            state: .constant(.disabled),
            title: "파일",
            description: description
        ){}
    }
    .padding(Spacing.x16)
}
