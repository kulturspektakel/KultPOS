//
//  FreeValueEntry.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import SwiftData

@Model class FreeValueEntry {
    var amount: Decimal
    var reason: String
    var log: TransactionLog?

    init(amount: Decimal, reason: String) {
        self.amount = amount
        self.reason = reason
    }
}
