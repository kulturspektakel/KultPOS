//
//  StandConfig.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation

struct StandConfig: Codable, Identifiable {
    var id: String { stand }
    let stand: String
    let emoji: String
    let items: [StandItem]
}
