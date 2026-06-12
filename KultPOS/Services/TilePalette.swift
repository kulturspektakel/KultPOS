//
//  TilePalette.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 12.06.26.
//

import SwiftUI

/// A curated set of accent colors for product tiles.
///
/// The colors are picked by hand and spaced roughly evenly around the color
/// wheel so that any two products read as clearly different, instead of
/// deriving an arbitrary hue from a hash — which tends to cluster into similar,
/// muddy tones with no guarantee that neighbouring tiles look distinct. Warm
/// yellow/orange is deliberately limited to a single amber, with extra weight
/// on the cool blues.
enum TilePalette {
    /// The accent colors, each dark enough to stay legible as tile text.
    static let accents: [Color] = [
        Color(hex: 0x8A2424), // red
        Color(hex: 0x0B5566), // sky
        Color(hex: 0x6A2A78), // plum
        Color(hex: 0x2C5410), // green
        Color(hex: 0x4A2E94), // purple
        Color(hex: 0x11487E), // blue
        Color(hex: 0x243A8C), // indigo
        Color(hex: 0x085041), // teal
        Color(hex: 0x8A2A5A), // pink
    ]

    /// The accent color for the item at the given position, cycling through the
    /// palette so neighbouring tiles in a section stay visually distinct.
    static func accent(at index: Int) -> Color {
        accents[index % accents.count]
    }
}

extension Color {
    /// Creates an opaque color from a 24-bit `0xRRGGBB` value.
    init(hex: UInt32) {
        let red = Double((hex >> 16) & 0xFF) / 255
        let green = Double((hex >> 8) & 0xFF) / 255
        let blue = Double(hex & 0xFF) / 255
        self.init(red: red, green: green, blue: blue)
    }
}
