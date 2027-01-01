//
//  FirstExperimentPrompt.swift
//  Labcord
//
//  Created by 정홍섭 on 12/31/26.
//

import ComposableArchitecture
import SwiftUI
import LabcordDesignSystem

struct FirstExperimentPrompt: View {
    let store: StoreOf<HomeFeature>

    @State private var hasFinishedGuideDelay = false
    
    private var isGuideVisible: Bool {
        store.shouldShowGuide && hasFinishedGuideDelay
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(alignment: .center, spacing: 32) {
                VStack(alignment: .center, spacing: 8) {
                    Text("첫 번째 실험을 시작해보세요")
                        .typography(.title3.emphasized)
                        .foregroundStyle(.semantic(.label(.primary), mode: .general))
                    
                    Text("프로토콜을 등록하고\n편하게 기록을 진행할 수 있어요.")
                        .typography(.subheadline.regular)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.semantic(.label(.secondary), mode: .general))
                }
                
                iOSButton(
                    size: .large,
                    width: 246,
                    label: "실험 등록하기",
                    action: { store.send(.registerExperimentTapped) })
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            Color.semantic(.overlay(.scrim), mode: .general)
                .ignoresSafeArea()
                .opacity(isGuideVisible ? 1 : 0)
                .allowsHitTesting(isGuideVisible)
                .onTapGesture {
                    store.send(.dismissGuideTapped)
                }

            VStack(alignment: .trailing) {
                TooltipGestureGuide(content: "제스처를 사용해 빠르고 편리하게\n기록하는 법을 배워보세요")
                    .opacity(isGuideVisible ? 1 : 0)
                    .contentShape(Rectangle())
                    .onTapGesture {}
                    .allowsHitTesting(isGuideVisible)

                iOSIconButton(
                    size: .large,
                    appearance: .neutral,
                    iconName: .questionmark,
                    action: { store.send(.openGuideTapped) }
                )
                .alignmentGuide(.trailing) { dimensions in
                    dimensions[HorizontalAlignment.center]
                }
            }
            .padding(.horizontal, Spacing.x20)
            .padding(.bottom, Spacing.x16)
        }
        .task {
            guard store.shouldShowGuide, !hasFinishedGuideDelay else { return }
            
            do {
                try await Task.sleep(for: .milliseconds(800))
            } catch {
                return
            }
            
            withAnimation(.easeOut(duration: 0.4)) {
                hasFinishedGuideDelay = true
            }
        }
    }
}

#Preview {
    FirstExperimentPrompt(
        store: Store(initialState: HomeFeature.State()) {
                    HomeFeature()
                }
    )
}
