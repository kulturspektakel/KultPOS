//
//  CartEntry.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation

struct CartEntry: Identifiable, Equatable {
    let id: String
    let productName: String
    let emoji: String
    let unitPrice: Double
    var quantity: Int

    var lineTotal: Double {
        unitPrice * Double(quantity)
    }
}
