//
//  TooltipGestureGuide.swift
//  Labcord
//
//  Created by 정홍섭 on 12/30/26.
//

import SwiftUI
import LabcordDesignSystem

struct TooltipGestureGuide: View {
    let content: String
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            Text(content)
                .typography(.callout.emphasized)
                .foregroundStyle(.semantic(.brand(.onSubtle)))
                .padding(.vertical, Spacing.x12)
                .padding(.horizontal, Spacing.x16)
                .background(
                    .semantic(.fill(.light)),
                    in: UnevenRoundedRectangle(
                        topLeadingRadius: Radius.sm,
                        bottomLeadingRadius: Radius.sm,
                        topTrailingRadius: Radius.sm
                    )
                )
            
            Rectangle()
                .foregroundStyle(.semantic(.fill(.light)))
                .frame(width: 24, height: 16)
                .clipShape(
                    Path { path in
                        path.move(to: .zero)
                        
                        path.addCurve(
                            to: CGPoint(x: 8, y: 3.2),
                            control1: CGPoint(x: 3.4, y: 0),
                            control2: CGPoint(x: 5.2, y: 0.6)
                        )
                        
                        path.addArc(
                            tangent1End: CGPoint(x: 24, y: 19.5),
                            tangent2End: CGPoint(x: 24, y: 0),
                            radius: 2.5
                        )
                        
                        path.addLine(to: CGPoint(x: 24, y: 0))

                        path.closeSubpath()
                    }
                )
        }
        .compositingGroup()
        .effectStyle(.shadow.medium, mode: .general)
    }
}

#Preview {
    TooltipGestureGuide(content: "제스처를 사용해 빠르고 편리하게\n기록하는 법을 배워보세요")
}
