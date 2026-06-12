//
//  TransactionItem.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import SwiftData

@Model class TransactionItem {
    var productID: String
    var productName: String
    var unitPrice: Decimal
    var quantity: Int
    var log: TransactionLog?

    init(productID: String, productName: String, unitPrice: Decimal, quantity: Int) {
        self.productID = productID
        self.productName = productName
        self.unitPrice = unitPrice
        self.quantity = quantity
    }
}
