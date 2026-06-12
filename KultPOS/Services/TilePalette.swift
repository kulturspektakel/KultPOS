//
//  TilePalette.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 12.06.26.
//

import SwiftUI

/// A harmonious fill / accent color pair for a product tile.
///
/// The colors are picked by hand so that any two products read as clearly
/// different, instead of deriving an arbitrary hue from a hash — which tends
/// to cluster into similar, muddy pastels with no guarantee that neighbouring
/// tiles look distinct.
struct TilePalette {
    /// Soft background fill for the tile.
    let fill: Color

    /// Darker, same-family color used for the name, price, and border so text
    /// stays legible on the fill.
    let accent: Color
}

extension TilePalette {
    /// The curated set of color pairs, spaced roughly evenly around the color
    /// wheel so adjacent tiles stand apart. Warm yellow/orange is deliberately
    /// limited to a single amber, with extra weight on the cool blues. Each
    /// pair is a light fill with a dark companion accent.
    static let all: [TilePalette] = [
        TilePalette(fill: Color(hex: 0xF1AEAE), accent: Color(hex: 0x8A2424)), // red
        TilePalette(fill: Color(hex: 0xF4B6D2), accent: Color(hex: 0x8A2A5A)), // pink
        TilePalette(fill: Color(hex: 0xE3B4EC), accent: Color(hex: 0x6A2A78)), // plum
        TilePalette(fill: Color(hex: 0xC9B6F2), accent: Color(hex: 0x4A2E94)), // purple
        TilePalette(fill: Color(hex: 0xB0C0F2), accent: Color(hex: 0x243A8C)), // indigo
        TilePalette(fill: Color(hex: 0xA9D0F2), accent: Color(hex: 0x11487E)), // blue
        TilePalette(fill: Color(hex: 0xA6E0EC), accent: Color(hex: 0x0B5566)), // sky
        TilePalette(fill: Color(hex: 0x9FE1CB), accent: Color(hex: 0x085041)), // teal
        TilePalette(fill: Color(hex: 0xBEDD9A), accent: Color(hex: 0x2C5410)), // green
        TilePalette(fill: Color(hex: 0xF6CE86), accent: Color(hex: 0x6A3D08)), // amber
    ]

    /// A stable palette entry for the given key, so a product always gets the
    /// same color across launches and never depends on its position in the grid.
    static func forKey(_ key: String) -> TilePalette {
        all[key.stableHashValue % all.count]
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
