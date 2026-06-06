//
//  TransactionLog.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import SwiftData
import UIKit

@Model class TransactionLog {
    var id: UUID
    var deviceID: String
    var standID: String
    var timestamp: Date
    var items: [TransactionItem]
    var freeValueEntries: [FreeValueEntry]
    var total: Double
    var paymentMethod: PaymentMethod

    init(id: UUID, standID: String, timestamp: Date, items: [TransactionItem], freeValueEntries: [FreeValueEntry], total: Double, paymentMethod: PaymentMethod) {
        self.id = id
        self.deviceID = UIDevice.current.identifierForVendor?.uuidString ?? "No device ID"
        self.standID = standID
        self.timestamp = timestamp
        self.items = items
        self.freeValueEntries = freeValueEntries
        self.total = total
        self.paymentMethod = paymentMethod
    }
}
