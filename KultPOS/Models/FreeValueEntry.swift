//
//  FreeValueEntry.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import SwiftData

@Model class FreeValueEntry {
    var amount: Float           // can be negative
    var reason: String
    
    init(amount: Float, reason: String) {
        self.amount = amount
        self.reason = reason
    }
}
