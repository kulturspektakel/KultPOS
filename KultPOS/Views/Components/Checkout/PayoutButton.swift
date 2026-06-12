//
//  PayoutButton.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 12.06.26.
//

import SwiftUI

/// A single large button shown in place of the payment methods when the
/// checkout total is negative, triggering a cash payout to the customer.
struct PayoutButton: View {
    let action: () -> Void

    var body: some View {
        HStack {
            PaymentMethodButton(
                title: "Auszahlung",
                systemImage: "arrow.uturn.left.circle",
                color: .red,
                action: action
            )
        }
        .padding(.horizontal)
    }
}
