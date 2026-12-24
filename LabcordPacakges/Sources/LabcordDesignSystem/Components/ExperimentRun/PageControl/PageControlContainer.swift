//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/24/26.
//

import SwiftUI

public struct PageControlContainer<Content: View>: View {
    @Binding private var selectedIndex: Int
    
    private let dotCount: Int
    private let mode: SemanticColorMode?
    private let content: (Int, PageControl) -> Content
    
    public init(
        dotCount: Int,
        selectedIndex: Binding<Int>,
        mode: SemanticColorMode? = nil,
        @ViewBuilder content: @escaping (Int, PageControl) -> Content
    ) {
        self.dotCount = max(0, dotCount)
        self._selectedIndex = selectedIndex
        self.mode = mode
        self.content = content
    }
    
    public var body: some View {
        content(
            selectedIndex,
            PageControl(
                dotCount: dotCount,
                selectedIndex: selectedIndex,
                mode: mode
            )
        )
        .contentShape(Rectangle())
        .gesture(swipeGesture)
    }
    
    private var swipeGesture: some Gesture {
        DragGesture(minimumDistance: 20)
            .onEnded { drag in
                let horizontal = drag.translation.width
                let vertical = drag.translation.height
                
                guard abs(horizontal) > abs(vertical), (0..<dotCount).contains(selectedIndex) else {
                    return
                }
                
                let nextIndex = selectedIndex + (horizontal < 0 ? 1 : -1)
                
                guard (0..<dotCount).contains(nextIndex) else { return }
                
                selectedIndex = nextIndex
            }
    }
}

#Preview("VStack - 본문 아래에 배치") {
    @Previewable @State var selectedIndex = 0
    
    PageControlContainer(dotCount: 3, selectedIndex: $selectedIndex) { index, dots in
        VStack {
            Text("Index \(index + 1) / 3")
            dots
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview("ZStack - 본문 위에 배치") {
    @Previewable @State var selectedIndex = 0
    
    PageControlContainer(dotCount: 3, selectedIndex: $selectedIndex) { index, dots in
        ZStack(alignment: .bottom) {
            Text("Index \(index + 1) / 3")
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            dots
                .padding(.bottom, 24)
        }
    }
}
