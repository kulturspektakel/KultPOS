//
//  CheckoutView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import OSLog
import SwiftData
import SwiftUI

struct CheckoutView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = CheckoutViewModel()
    @Environment(SumUpService.self) private var sumUpService

    var body: some View {
        VStack {
            Spacer()

            TotalDisplay(total: viewModel.total)

            Spacer()

            if viewModel.isPayout {
                PayoutButton {
                    viewModel.showPayoutSheet = true
                }
            } else {
                PaymentButtons(
                    viewModel: viewModel,
                    onCashPayment: {
                        //viewModel.showCashOverlay = false
                        logTransaction(paymentMethod: .cash)
                        appState.clearCart()
                        appState.navigationPath.removeLast()
                    },
                    onCardPayment: {
                        sumUpService.requestCheckout(
                            total: viewModel.total,
                            title: appState.selectedBooth
                        ) { success in
                            Task { @MainActor in
                                guard success else { return }
                                logTransaction(paymentMethod: .sumup)
                                appState.clearCart()
                                appState.navigationPath.removeLast()
                            }
                        }
                    },
                    onGutscheinPayment: {
                        viewModel.showGutscheinConfirmation = true
                    }
                )
            }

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
        .alert("Zahlung mit Gutschein", isPresented: $viewModel.showGutscheinConfirmation) {
            Button("Nein", role: .cancel) {}
            Button("Ja") {
                logTransaction(paymentMethod: .gutschein)
                appState.clearCart()
                appState.navigationPath.removeLast()
            }
        } message: {
            Text("Ein Gutschein kann für genau ein Produkt eingelöst werden. Wurden ausreichend Gutscheine für die Anzahl der gewünschten Produkte gegeben?")
        }
        .sheet(isPresented: $viewModel.showPayoutSheet) {
            PayoutSheet(
                amount: abs(viewModel.total),
                onConfirm: {
                    viewModel.showPayoutSheet = false
                    logTransaction(paymentMethod: .cash)
                    appState.clearCart()
                    appState.navigationPath.removeLast()
                },
                onCancel: {
                    viewModel.showPayoutSheet = false
                }
            )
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
    /// Regular and deposit items are stored as `TransactionItem`s; free entries are
    /// stored as `FreeValueEntry`s with their custom amount and reason.
    private func logTransaction(paymentMethod: PaymentMethod) {
        let cartItems = appState.checkoutCartItems

        let items = cartItems
            .filter { !$0.isFreeEntry }
            .map { entry in
                TransactionItem(
                    productID: entry.id,
                    productName: entry.productName,
                    unitPrice: entry.unitPrice,
                    quantity: entry.quantity
                )
            }

        let freeValueEntries = cartItems
            .filter(\.isFreeEntry)
            .map { entry in
                FreeValueEntry(amount: entry.unitPrice, reason: entry.reason ?? entry.productName)
            }

        let log = TransactionLog(
            standID: appState.selectedBooth ?? "Unknown",
            items: items,
            freeValueEntries: freeValueEntries,
            total: appState.checkoutTotal,
            paymentMethod: paymentMethod
        )

        modelContext.insert(log)

        // Persist immediately so a completed sale isn't lost if the app is
        // terminated before SwiftData's autosave runs.
        do {
            try modelContext.save()
        } catch {
            Logger.database.error("Failed to save transaction log: \(error, privacy: .public)")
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
    .environment(SumUpService())
}
