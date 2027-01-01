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
        case gestureGuide
        case experimentRegistration
    }
    
    @ObservableState
    struct State: Equatable {
        @Shared(.appStorage("hasCompletedOnboarding"))
        var hasCompletedOnboarding = false
        
        var home = HomeFeature.State()
        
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
        case home(HomeFeature.Action)
    }
    
    var body: some Reducer<State, Action> {
        Scope(state: \.home, action: \.home) {
            HomeFeature()
        }
        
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
                
            case .home(.openGuideTapped):
                guard state.path.isEmpty else { return .none }
                state.path.append(.gestureGuide)
                return .none
                
            case .home(.delegate(.openExperimentRegistration)):
                guard state.path.isEmpty else { return .none }
                state.path.append(.experimentRegistration)
                return .none
                
            case .path, .home:
                return .none
            }
        }
        .forEach(\.path, action: \.path)
    }
}

extension AppFeature.Path.State: Equatable {}
