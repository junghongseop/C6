//
//  File.swift
//  labcord-package-swift
//
//  Created by 정홍섭 on 12/17/26.
//

import Foundation
import OSLog

public enum Log {
    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "Labcord",
        category: "Labcord"
    )
    
    public static func debug(
        _ message: @autoclosure () -> String,
        file: String = #fileID,
        function: String = #function,
        line: Int = #line
    ) {
        write(.debug, icon: "🐞", message: message, file: file, function: function, line: line)
    }
    
    public static func error(
        _ message: @autoclosure () -> String,
        file: String = #fileID,
        function: String = #function,
        line: Int = #line
    ) {
        write(.error, icon: "🚨", message: message, file: file, function: function, line: line)
    }
    
    private static func write(
        _ level: OSLogType,
        icon: String,
        message: () -> String,
        file: String,
        function: String,
        line: Int
    ) {
        #if DEBUG
        let fileName = String(file.split(separator: "/").last ?? Substring(file))
        let text = message()
        
        logger.log(
            level: level,
            "\(icon, privacy: .public) [\(fileName, privacy: .public): \(line, privacy: .public)] \(function, privacy: .public) → \(text, privacy: .public)"
        )
        #endif
    }
}
