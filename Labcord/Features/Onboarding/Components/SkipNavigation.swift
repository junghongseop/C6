//
//  SkipNavigation.swift
//  Labcord
//
//  Created by 정홍섭 on 12/27/26.
//

import SwiftUI
import LabcordDesignSystem

struct SkipNavigation: View {
    let onSkip: () -> Void

    var body: some View {
        HStack {
            Spacer()

            iOSButton(
                size: .medium,
                appearance: .accent,
                width: 87,
                label: "건너뛰기",
                action: onSkip
            )
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .frame(height: 70)
    }
}

#Preview {
    ZStack {
        Color(.clear)

        SkipNavigation(onSkip: {})
    }
}
