//
//  TransactionLog.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import SwiftData
import UIKit

enum PaymentMethod: Codable {
    case cash
    case sumup
    
    nonisolated func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .cash: try container.encode("cash")
        case .sumup: try container.encode("sumup")
        }
    }
}

@Model class TransactionLog {
    var id: UUID
    var deviceID: String          // UIDevice.identifierForVendor
    var standID: String
    var timestamp: Date
    var items: [TransactionItem]
    var freeValueEntries: [FreeValueEntry]
    var total: Float
    var paymentMethod: PaymentMethod  // .cash | .sumup

    init(id: UUID, standID: String, timestamp: Date, items: [TransactionItem], freeValueEntries: [FreeValueEntry], total: Float, paymentMethod: PaymentMethod) {
        self.id = UUID()
        self.deviceID = UIDevice.current.identifierForVendor?.uuidString ?? "No device ID"
        self.standID = standID
        self.timestamp = timestamp
        self.items = items
        self.freeValueEntries = freeValueEntries
        self.total = total
        self.paymentMethod = paymentMethod
    }
}
