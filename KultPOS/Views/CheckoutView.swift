//
//  CheckoutView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftData
import SwiftUI

struct CheckoutView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = CheckoutViewModel()
    @State private var sumUpService = SumUpService()

    var body: some View {
        VStack {
            Spacer()

            TotalDisplay(total: viewModel.total)

            Spacer()

            PaymentButtons(
                viewModel: viewModel,
                onCardPayment: {
                    sumUpService.requestCheckout(
                        total: appState.checkoutTotal,
                        title: appState.selectedBooth
                    ) { success in
                        Task { @MainActor in
                            guard success else { return }
                            logTransaction(paymentMethod: .sumup)
                            appState.clearCart()
                            appState.navigationPath.removeLast()
                        }
                    }
                }
            )

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.secondarySystemGroupedBackground))
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .alert("SumUp Fehler", isPresented: Binding(
            get: { sumUpService.errorMessage != nil },
            set: { if !$0 { sumUpService.errorMessage = nil } }
        )) {
            Button("OK") {
                sumUpService.errorMessage = nil
            }
        } message: {
            if let message = sumUpService.errorMessage {
                Text(message)
            }
        }
        .sheet(isPresented: $viewModel.showCashOverlay, onDismiss: {
            viewModel.resetCashInput()
        }) {
            CashPaymentSheet(
                viewModel: viewModel,
                onConfirm: {
                    viewModel.showCashOverlay = false
                    logTransaction(paymentMethod: .cash)
                    appState.clearCart()
                    appState.navigationPath.removeLast()
                }
            )
        }
        .onAppear {
            viewModel.total = appState.checkoutTotal
        }
    }

    // MARK: - Logging

    /// Creates a `TransactionLog` with structured line items and persists it via SwiftData.
    private func logTransaction(paymentMethod: PaymentMethod) {
        let items = appState.checkoutCartItems.map { entry in
            TransactionItem(
                productID: entry.id,
                productName: entry.productName,
                unitPrice: entry.unitPrice,
                quantity: entry.quantity
            )
        }

        let log = TransactionLog(
            standID: appState.selectedBooth ?? "Unknown",
            items: items,
            total: appState.checkoutTotal,
            paymentMethod: paymentMethod
        )

        modelContext.insert(log)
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
