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
    let items: [StandItem]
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
