//
//  CheckoutView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI

struct CheckoutView: View {
    @Environment(AppState.self) private var appState
    @State private var viewModel = CheckoutViewModel()

    var body: some View {
        VStack {
            Spacer()

            TotalDisplay(total: viewModel.total)

            Spacer()

            PaymentButtons(viewModel: viewModel)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.secondarySystemGroupedBackground))
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $viewModel.showCashOverlay, onDismiss: {
            viewModel.resetCashInput()
        }) {
            CashPaymentSheet(
                viewModel: viewModel,
                onConfirm: {
                    viewModel.showCashOverlay = false
                    appState.clearCart()
                    appState.navigationPath.removeLast()
                }
            )
        }
        .onAppear {
            viewModel.total = appState.checkoutTotal
        }
    }
}

#Preview {
    let appState = AppState()
    appState.checkoutTotal = 13.50

    return NavigationStack {
        CheckoutView()
    }
    .environment(appState)
}
