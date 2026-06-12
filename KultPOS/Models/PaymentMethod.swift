//
//  PaymentMethod.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import Foundation

enum PaymentMethod: String, Codable {
    case cash
    case sumup
    case gutschein

    /// The German, user-facing name of the payment method.
    var displayName: String {
        switch self {
        case .cash: "Barzahlung"
        case .sumup: "Kartenzahlung"
        case .gutschein: "Gutschein"
        }
    }

    /// An SF Symbol representing the payment method.
    var systemImage: String {
        switch self {
        case .cash: "banknote"
        case .sumup: "creditcard"
        case .gutschein: "ticket"
        }
    }
}
