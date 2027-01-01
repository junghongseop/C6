//
//  HomeFeature.swift
//  Labcord
//
//  Created by 정홍섭 on 12/31/26.
//

import ComposableArchitecture

@Reducer
nonisolated struct HomeFeature {
    @ObservableState
    struct State: Equatable {
        @Shared(.appStorage("hasDismissedGestureGuide"))
        var hasDismissedGestureGuide = false
        
        var shouldShowGuide: Bool {
            !hasDismissedGestureGuide
        }
    }
    
    enum Action {
        case dismissGuideTapped
        case openGuideTapped
        case registerExperimentTapped
        case delegate(Delegate)
        
        enum Delegate {
            case openExperimentRegistration
        }
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .registerExperimentTapped:
                return .send(.delegate(.openExperimentRegistration))

            case .dismissGuideTapped, .openGuideTapped:
                state.$hasDismissedGestureGuide.withLock { $0 = true }
                return .none
                
            case .delegate:
                return .none
            }
        }
    }
}
