//
//  OnboardingView.swift
//  Labcord
//
//  Created by 정홍섭 on 12/24/26.
//

import ComposableArchitecture
import SwiftUI
import LabcordDesignSystem

struct OnboardingView: View {
    @State private var store = Store(initialState: OnboardingFeature.State()) {
        OnboardingFeature()
    }

    private var step: OnboardingStep { store.step }

    var body: some View {
        Color.clear
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                VStack(spacing: 3) {
                    if step == .record {
                        SkipNavigation().hidden()
                    } else {
                        SkipNavigation()
                    }

                    VStack(alignment: .leading, spacing: step == .gesture ? 26 : Spacing.x24) {
                        VStack(alignment: .leading, spacing: Spacing.x16) {
                            Text(step.title)
                                .typography(.title1.emphasized)
                                .kerning(0.38)
                                .foregroundStyle(.semantic(.label(.primary)))

                            Text(step.description)
                                .typography(.body.regular)
                                .foregroundStyle(.semantic(.label(.secondary)))
                        }
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.horizontal, Spacing.x16)

                        OnboardingIllustration(step: step)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
            .overlay(alignment: .bottom) {
                OnboardingFooter(
                    step: step,
                    onNext: {
                        guard step.next != nil else { return }
                        store.send(.nextButtonTapped)
                    },
                    onPrev: {
                        guard step.previous != nil else { return }
                        store.send(.previousButtonTapped)
                    }
                )
            }
    }
}

#Preview {
    OnboardingView()
}
