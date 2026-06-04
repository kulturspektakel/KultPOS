//
//  Utilities.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 04.06.26.
//

import Foundation

struct Utilities {
    static func formattedPrice(_ price: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "EUR"
        formatter.locale = Locale(identifier: "de_DE")
        return formatter.string(from: NSNumber(value: price)) ?? "\(price) €"
    }
}
