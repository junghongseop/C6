//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import SwiftUI

public enum OverlayFade {
    public static var top: some View {
        fadeStack(from: .top, to: .bottom)
    }
    
    public static var bottom: some View {
        fadeStack(from: .bottom, to: .top)
    }
    
    private static func fadeStack(
        from startPoint: UnitPoint,
        to endPoint: UnitPoint
    ) -> some View {
        ZStack {
            fade(Color(.fadeBlack), from: startPoint, to: endPoint)
                .opacity(0.1)
            
            fade(Color(.fadeGray40), from: startPoint, to: endPoint)
            fade(Color(.fadeGray50), from: startPoint, to: endPoint)
        }
    }
    
    private static func fade(
        _ color: Color,
        from startPoint: UnitPoint,
        to endPoint: UnitPoint
    ) -> LinearGradient {
        LinearGradient(
            stops: [
                .init(color: color, location: 0),
                .init(color: color.opacity(0), location: 1)
            ],
            startPoint: startPoint,
            endPoint: endPoint
        )
    }
}
