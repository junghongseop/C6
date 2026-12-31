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
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .dismissGuideTapped, .openGuideTapped:
                state.$hasDismissedGestureGuide.withLock { $0 = true }
                return .none
            }
        }
    }
}
