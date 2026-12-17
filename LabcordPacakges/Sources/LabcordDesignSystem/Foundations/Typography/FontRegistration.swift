//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import CoreText
import Foundation
import LabcordShared

public enum FontRegistration {
    private static let registration: Void = {
        guard let fontURL = Bundle.module.url(
            forResource: "PretendardVariable",
            withExtension: "ttf"
        ) else {
            Log.error("패키지 번들에서 PretendardVariable.ttf 찾기 실패")
            return
        }
        
        var registrationError: Unmanaged<CFError>?
        let didRegister = CTFontManagerRegisterFontsForURL(
            fontURL as CFURL,
            .process,
            &registrationError
        )
        
        if didRegister {
            Log.debug("Pretendard 등록 성공")
            return
        }
        
        let error = registrationError?.takeRetainedValue()
        let code = error.map { String(CFErrorGetCode($0)) } ?? "unknown"
        
        Log.error("Pretendard 등록 실패 (오류 코드 \(code)")
    }()
    
    public static func register() {
        _ = registration
    }
}
