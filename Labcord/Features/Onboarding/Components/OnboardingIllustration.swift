//
//  OnboardingIllustration.swift
//  Labcord
//
//  Created by 정홍섭 on 12/28/26.
//

import SwiftUI
import LabcordDesignSystem

struct OnboardingIllustration: View {
    let step: OnboardingStep
    
    @ViewBuilder
    var body: some View {
        switch step {
        case .protocolIntro:
            cardImage(Image(.onboarding1))
        case .gesture:
            Color.clear
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .overlay(alignment: .top) {
                    Image(.onboarding2)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                        .clipped()
                        .ignoresSafeArea(edges: .bottom)
                }
        case .record:
            cardImage(Image(.onboarding3))
        }
    }
    
    private func cardImage(_ image: Image) -> some View {
        image
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity, maxHeight: 556.03, alignment: .top)
            .cornerRadius(Radius.lg)
            .effectStyle(.shadow.medium, mode: .general)
            .padding(.horizontal, Spacing.x16)
    }
}
