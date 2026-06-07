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

    var body: some View {
        HStack {
            PaymentMethodButton(
                title: "Barzahlung",
                systemImage: "banknote",
                color: .green
            ) {
                viewModel.showCashOverlay = true
            }

            PaymentMethodButton(
                title: "Kartenzahlung",
                systemImage: "creditcard",
                color: .blue
            ) {
                // Card payment — to be implemented later
            }
        }
        .padding(.horizontal)
    }
}
