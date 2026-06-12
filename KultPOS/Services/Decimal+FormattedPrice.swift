//
//  Decimal+FormattedPrice.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import Foundation

extension Decimal {
    /// Formats the value as a EUR currency string using German locale.
    var formattedAsPrice: String {
        self.formatted(
            .currency(code: "EUR")
            .locale(Locale(identifier: "de_DE"))
        )
    }
}
