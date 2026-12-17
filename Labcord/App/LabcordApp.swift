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
    init() {
        FontRegistration.register()
    }
    
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
    }
}
