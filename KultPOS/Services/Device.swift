//
//  Device.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 11.06.26.
//

import UIKit

/// Resolves device-specific values that would otherwise pull UIKit into
/// platform-agnostic model types.
enum Device {
    /// A stable per-install identifier, or a fallback when none is available.
    static var identifier: String {
        UIDevice.current.identifierForVendor?.uuidString ?? "No device ID"
    }
}
