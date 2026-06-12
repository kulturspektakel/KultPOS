//
//  FreeEntrySheet.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 10.06.26.
//

import SwiftUI

/// Collects a custom positive amount and a reason for a "Freie Eingabe" cart
/// item. Both fields are required; the confirmation button stays disabled until
/// the amount is a valid euro value and a reason is provided.
struct FreeEntrySheet: View {
    @Bindable var viewModel: FreeEntryViewModel
    let onAdd: (Decimal, String) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Betrag") {
                    TextField("0,00 €", text: $viewModel.amountText)
                        .keyboardType(.decimalPad)
                }

                Section("Grund") {
                    TextField("Grund eingeben", text: $viewModel.reason)
                }
            }
            .navigationTitle("Freie Eingabe")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen", action: dismiss.callAsFunction)
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Hinzufügen", action: add)
                        .disabled(!viewModel.canSubmit)
                }
            }
        }
    }

    private func add() {
        guard let amount = viewModel.amount, viewModel.canSubmit else { return }
        onAdd(amount, viewModel.trimmedReason)
        dismiss()
    }
}

#Preview {
    FreeEntrySheet(viewModel: FreeEntryViewModel()) { _, _ in }
}
