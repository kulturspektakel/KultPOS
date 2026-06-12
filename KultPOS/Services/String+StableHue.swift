//
//  String+StableHue.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import SwiftUI

extension String {
    /// A non-negative, deterministic hash (djb2) that stays consistent across
    /// app launches, unlike `hashValue`. Used to map a name onto a stable color.
    var stableHashValue: Int {
        // Mask off the sign bit instead of using `abs`, which would trap on
        // `Int.min` if the overflowing hash ever lands there.
        let hash = self.utf8.reduce(5381) { ($0 &<< 5) &+ $0 &+ Int($1) }
        return hash & .max
    }

    /// A stable hue value (0...1) derived from ``stableHashValue``.
    var stableHue: Double {
        Double(stableHashValue % 360) / 360.0
    }

    /// A gradient pair derived from the string's stable hue.
    var gradientColors: [Color] {
        let shiftedHue = (stableHue + 0.08).truncatingRemainder(dividingBy: 1.0)
        return [
            Color(hue: stableHue, saturation: 0.55, brightness: 0.95),
            Color(hue: shiftedHue, saturation: 0.4, brightness: 0.85)
        ]
    }

    /// A deep accent color derived from the string's stable hue.
    var deepAccentColor: Color {
        Color(hue: stableHue, saturation: 0.6, brightness: 0.5)
    }
}
