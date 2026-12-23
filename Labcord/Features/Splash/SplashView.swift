//
//  SplashView.swift
//  Labcord
//
//  Created by 정홍섭 on 12/14/26.
//

import SwiftUI
import LabcordDesignSystem

struct SplashView: View {
    var body: some View {
        ZStack {
            Color.semantic(.fill(.primaryBrand), mode: .general)
            
            Image(.splashLogo)
                .resizable()
                .frame(width: 122.46, height: 120)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    SplashView()
}
