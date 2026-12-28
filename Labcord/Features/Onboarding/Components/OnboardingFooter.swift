//
//  OnboardingFooter.swift
//  Labcord
//
//  Created by 정홍섭 on 12/28/26.
//

import SwiftUI
import LabcordDesignSystem

struct OnboardingFooter: View {
    let step: OnboardingStep
    let onNext: () -> Void
    let onPrev: () -> Void
    
    var body: some View {
        VStack(spacing: -1) {
            PageControl(
                dotCount: OnboardingStep.allCases.count,
                selectedIndex: step.rawValue
            )
            HStack(spacing: Spacing.x8) {
                if step != .protocolIntro {
                    iOSButton(
                        size: .large,
                        appearance: .plain,
                        width: 100,
                        label: "이전",
                        action: onPrev
                    )
                }
                
                iOSButton(
                    size: .large,
                    width: .infinity,
                    label: step.next == nil ? "시작" : "다음",
                    action: onNext
                )
            }
            .padding([.horizontal, .top], Spacing.x16)
            .background {
                if step != .gesture {
                    Rectangle()
                        .fill(.semantic(.background(.primary)))
                        .ignoresSafeArea(edges: .bottom)
                }
            }
        }
    }
}

#Preview("온보딩 하단 · 단계 전환") {
    @Previewable @State var step: OnboardingStep = .protocolIntro

    VStack {
        Spacer()

        OnboardingFooter(step: step, onNext: {}, onPrev: {})
    }
}
