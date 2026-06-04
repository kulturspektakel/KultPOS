//
//  StandConfig.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import SwiftUI

struct StandConfig: Codable, Identifiable {
    var id: String { stand }
    let stand: String
    let emoji: String
    let items: [StandItem]
    
    var hue: Double {
        let hash = abs(stand.hashValue)
        return Double(hash % 360) / 360.0
    }

    var gradientColors: [Color] {
        [
            Color(hue: hue, saturation: 0.55, brightness: 0.95),
            Color(hue: (hue + 0.08).truncatingRemainder(dividingBy: 1.0), saturation: 0.4, brightness: 0.85)
        ]
    }

    var accentColor: Color {
        Color(hue: hue, saturation: 0.6, brightness: 0.5)
    }
}

struct StandItem: Codable, Identifiable {
    var id: String { name }
    let name: String
    let price: Double
    let emoji: String
    
    /// Generates a consistent pastel color from the product name
    var pastelColor: Color {
        let hash = abs(name.hashValue)
        let hue = Double(hash % 360) / 360.0
        return Color(hue: hue, saturation: 0.35, brightness: 0.95)
    }
    
    var accentColor: Color {
        let hash = abs(name.hashValue)
        let hue = Double(hash % 360) / 360.0
        return Color(hue: hue, saturation: 0.6, brightness: 0.7)
    }
}
