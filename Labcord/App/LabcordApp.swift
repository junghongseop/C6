//
//  LabcordApp.swift
//  Labcord
//
//  Created by 정홍섭 on 12/3/26.
//

import SwiftUI
import LabcordDesignSystem

@main
struct LabcordApp: App {
    @State private var isSplashActive = true
    
    init() {
        FontRegistration.register()
    }
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                OnboardingView()

                if isSplashActive {
                    SplashView()
                        .transition(.opacity)
                        .zIndex(1)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                withAnimation {
                                    self.isSplashActive = false
                                }
                            }
                        }
                }
            }
        }
    }
}
