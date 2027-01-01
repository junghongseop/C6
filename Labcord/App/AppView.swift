//
//  AppView.swift
//  Labcord
//
//  Created by 정홍섭 on 12/29/26.
//

import ComposableArchitecture
import SwiftUI

struct AppView: View {
    @State private var store = Store(initialState: AppFeature.State()) {
        AppFeature()
    }

    var body: some View {
        @Bindable var store = store
        
        NavigationStack(path: $store.scope(\.path, action: \.path)) {
            HomeView(store: store.scope(state: \.home, action: \.home))
        } destination: { store in
            switch store.case {
            case .onboarding(let store):
                OnboardingView(store: store)
                    .navigationBarBackButtonHidden()
                
            case .gestureGuide:
                GestureGuideView()
                
            case .experimentRegistration:
                ExperimentRegistrationView()
                    .navigationBarBackButtonHidden()
            }
        }
    }
}

#Preview {
    AppView()
}
