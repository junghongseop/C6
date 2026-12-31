//
//  HomeView.swift
//  Labcord
//
//  Created by 정홍섭 on 12/14/26.
//

import ComposableArchitecture
import SwiftUI

struct HomeView: View {
    let store: StoreOf<HomeFeature>
    
    @Shared(.appStorage("hasRegisteredExperiment"))
    var hasRegisteredExperiment = false
    
    var body: some View {
        if hasRegisteredExperiment {
            ExperimentList()
        } else {
            FirstExperimentPrompt(store: store)
        }
    }
}

#Preview {
    HomeView(
        store: Store(initialState: HomeFeature.State()) {
            HomeFeature()
        }
    )
}
