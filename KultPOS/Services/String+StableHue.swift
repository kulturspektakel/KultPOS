//
//  String+StableHue.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import SwiftUI

extension String {
    /// A stable hue value (0...1) derived from a deterministic hash (djb2).
    /// Unlike `hashValue`, this is consistent across app launches.
    var stableHue: Double {
        // Mask off the sign bit instead of using `abs`, which would trap on
        // `Int.min` if the overflowing hash ever lands there.
        let hash = self.utf8.reduce(5381) { ($0 &<< 5) &+ $0 &+ Int($1) }
        return Double((hash & .max) % 360) / 360.0
    }

    /// A pastel color derived from the string's stable hue.
    var pastelColor: Color {
        Color(hue: stableHue, saturation: 0.35, brightness: 0.95)
    }

    /// A darker accent color derived from the string's stable hue.
    var accentHueColor: Color {
        Color(hue: stableHue, saturation: 0.6, brightness: 0.7)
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
