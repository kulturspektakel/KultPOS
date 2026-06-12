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
    let unitPrice: Decimal
    var quantity: Int

    /// Reason for a free entry. `nil` for regular products and deposit items.
    var reason: String?

    /// Free entries are unique per checkout: their amount is fixed at creation,
    /// they don't merge with matching items, and they have no quantity stepper.
    var isFreeEntry: Bool = false

    var lineTotal: Decimal {
        unitPrice * Decimal(quantity)
    }
}
