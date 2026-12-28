//
//  OnboardingStep.swift
//  Labcord
//
//  Created by 정홍섭 on 12/28/26.
//

import Foundation

nonisolated enum OnboardingStep: Int, CaseIterable {
    case protocolIntro
    case gesture
    case record
    
    var title: String {
        switch self {
        case .protocolIntro:
            "프로토콜 하나로,\n실험을 간편하게"
        case .gesture:
            "필요한 순간,\n동작으로 빠르게"
        case .record:
            "실험이 끝나면,\n하나의 기록으로"
        }
    }
    
    var description: String {
        switch self {
        case .protocolIntro:
            "프로토콜에 있는 타이머와 실험 용어\n그리고 약어까지 자동으로 찾아줘요."
        case .gesture:
            "iPhone과 Apple Watch의 제스처로\n음성 녹음 · 사진 촬영 · 영상 녹화를 시작할 수 있어요."
        case .record:
            "실험 중 남긴 기록을 모아서\n시간 순으로 확인하고 수정할 수 있어요."
        }
    }
    
    var next: Self? {
        Self(rawValue: rawValue + 1)
    }
    
    var previous: Self? {
        Self(rawValue: rawValue - 1)
    }
}
