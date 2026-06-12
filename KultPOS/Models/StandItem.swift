//
//  StandItem.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import Foundation

struct StandItem: Codable, Identifiable {
    var id: String { name }
    let name: String
    let price: Decimal
    let emoji: String
}
