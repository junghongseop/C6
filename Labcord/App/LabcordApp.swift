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
                AppView()

                if isSplashActive {
                    SplashView()
                        .transition(.opacity)
                        .zIndex(1)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                                withAnimation(.easeOut(duration: 0.6)) {
                                    self.isSplashActive = false
                                }
                            }
                        }
                }
            }
        }
    }
}
