//
//  AppFeature.swift
//  Labcord
//
//  Created by 정홍섭 on 12/29/26.
//

import ComposableArchitecture

@Reducer
nonisolated struct AppFeature {
    @Reducer
    enum Path {
        case onboarding(OnboardingFeature)
    }
    
    @ObservableState
    struct State: Equatable {
        @Shared(.appStorage("hasCompletedOnboarding"))
        var hasCompletedOnboarding = false
        
        var path = StackState<Path.State>()
        
        init() {
            if !hasCompletedOnboarding {
                path.append(.onboarding(OnboardingFeature.State()))
            }
        }
    }
    
    enum Action {
        case path(StackActionOf<Path>)
        case returnHome(StackElementID)
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case let .path(.element(id: id, action: .onboarding(.finished))):
                guard state.path.ids.last == id else { return .none }
                state.$hasCompletedOnboarding.withLock { $0 = true }
                return .send(.returnHome(id))
                
            case let .returnHome(id):
                guard state.path.ids.last == id else { return .none }
                state.path.removeAll()
                return .none
                
            case .path:
                return .none
            }
        }
        .forEach(\.path, action: \.path)
    }
}

extension AppFeature.Path.State: Equatable {}
