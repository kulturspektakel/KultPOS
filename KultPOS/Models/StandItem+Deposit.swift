//
//  StandItem+Deposit.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 10.06.26.
//

import Foundation

extension StandItem {
    /// Deposit charged when handing out a reusable cup or dish (+2 €).
    ///
    /// Defined once as a shared constant so the item is tracked in the
    /// database without instantiating a new `StandItem` on every use.
    static let pfand = StandItem(name: "Pfand", price: 2.0, emoji: "🥤")

    /// Deposit refund when a reusable cup or dish is returned (−2 €).
    ///
    /// The negative price lets the checkout sum drop below zero.
    static let pfandReturn = StandItem(name: "Pfandrückgabe", price: -2.0, emoji: "♻️")

    /// Deposit items that are always shown in the product selection,
    /// independent of `stand_config.json`.
    static let depositItems: [StandItem] = [.pfand, .pfandReturn]
}
