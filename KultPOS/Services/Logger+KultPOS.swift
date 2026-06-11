//
//  Logger+KultPOS.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 11.06.26.
//

import OSLog

extension Logger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "KultPOS"

    /// Logs related to loading the stand configuration.
    static let standConfig = Logger(subsystem: subsystem, category: "StandConfig")

    /// Logs related to SumUp card payments.
    static let sumUp = Logger(subsystem: subsystem, category: "SumUp")

    /// Logs related to SwiftData persistence.
    static let database = Logger(subsystem: subsystem, category: "Database")
}
