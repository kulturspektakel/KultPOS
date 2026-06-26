//
//  PaymentButtons.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// Two large buttons for selecting the payment method.
struct PaymentButtons: View {
    @Bindable var viewModel: CheckoutViewModel
    let onCashPayment: () -> Void
    let onCardPayment: () -> Void
    let onGutscheinPayment: () -> Void

    var body: some View {
        HStack {
            PaymentMethodButton(
                title: "Barzahlung",
                systemImage: "banknote",
                color: .green
            ) {
                onCashPayment()
            }

            PaymentMethodButton(
                title: "Kartenzahlung",
                systemImage: "creditcard",
                color: .blue,
                action: onCardPayment
            )

            PaymentMethodButton(
                title: "Gutschein",
                systemImage: "ticket",
                color: .orange,
                action: onGutscheinPayment
            )
        }
        .padding(.horizontal)
    }
}
