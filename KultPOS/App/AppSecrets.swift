//
//  AppSecrets.swift
//  KultPOS
//

import Foundation

/// Read-only access to secrets injected at build time.
///
/// Values come from `Config/Secrets.xcconfig` (git-ignored) via build settings
/// into `Info.plist`. See `Config/Secrets.example.xcconfig` for setup.
nonisolated enum AppSecrets {
    /// The SumUp affiliate key, or `nil` if it has not been configured.
    static var sumUpAffiliateKey: String? {
        value(forInfoDictionaryKey: "SumUpAffiliateKey")
    }

    /// Returns a non-empty, non-placeholder value from the app's Info.plist.
    private static func value(forInfoDictionaryKey key: String) -> String? {
        guard let value = Bundle.main.object(forInfoDictionaryKey: key) as? String else {
            return nil
        }

        let trimmed = value.trimmingCharacters(in: .whitespaces)
        // An unresolved `$(...)` or the template placeholder means the key was never set.
        guard !trimmed.isEmpty, !trimmed.hasPrefix("$("), trimmed != "your-affiliate-key-here" else {
            return nil
        }
        return trimmed
    }
}
