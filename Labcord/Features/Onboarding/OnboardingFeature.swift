//
//  OnboardingFeature.swift
//  Labcord
//
//  Created by 정홍섭 on 12/28/26.
//

import ComposableArchitecture

@Reducer
nonisolated struct OnboardingFeature {
    @ObservableState
    struct State: Equatable {
        var step: OnboardingStep = .protocolIntro
    }
    
    enum Action {
        case nextButtonTapped
        case previousButtonTapped
        case skipButtonTapped
        case finished
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .nextButtonTapped:
                if state.step == .record {
                    return .send(.finished)
                }

                guard let next = state.step.next else { return .none }
                state.step = next
                
            case .previousButtonTapped:
                guard let previous = state.step.previous else { return .none }
                state.step = previous
                
            case .skipButtonTapped:
                return .send(.finished)
                
            case .finished:
                return .none
            }
            
            return .none
        }
    }
}
