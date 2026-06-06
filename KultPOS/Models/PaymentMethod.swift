//
//  PaymentMethod.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import Foundation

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
