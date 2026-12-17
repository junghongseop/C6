//
//  SwiftUIView.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import CoreText
import Foundation

public enum FontRegistration {
    private enum RegistrationError: Error {
        case fontFileNotFound
        case registrationFailed(String)
    }
    
    private static let result: Result<Void, RegistrationError> = {
        guard let fontURL = Bundle.module.url(
            forResource: "PretendardVariable",
            withExtension: "ttf"
        ) else {
            return .failure(.fontFileNotFound)
        }
        
        var registrationError: Unmanaged<CFError>?
        let didRegister = CTFontManagerRegisterFontsForURL(
            fontURL as CFURL,
            .process,
            &registrationError
        )
        
        if didRegister { return .success(()) }
        
        let message: String
        if let registrationError{
            let error = registrationError.takeRetainedValue()
            message = CFErrorCopyDescription(error) as String
        } else {
            message = "CoreText가 오류 상세 정보 반환 실패"
        }
        
        return .failure(.registrationFailed(message))
    }()
    
    public static func register() throws {
        try result.get()
    }
}
