//
//  PayoutSheet.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 12.06.26.
//

import SwiftUI

/// Sheet shown when the checkout total is negative, confirming a cash payout
/// to the customer (e.g. when returning deposits).
struct PayoutSheet: View {
    /// The amount the customer receives, as a positive value.
    let amount: Decimal
    let onConfirm: () -> Void
    let onCancel: () -> Void

    var body: some View {
        NavigationStack {
            VStack {
                Spacer()

                Text("Der Kunde erhält \(amount.formattedAsPrice) in Bar.")
                    .font(.title2.bold())
                    .multilineTextAlignment(.center)

                Spacer()

                Button(action: onConfirm) {
                    Label("Auszahlung bestätigen", systemImage: "checkmark.circle.fill")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(Color.green)
                        )
                        .contentShape(.rect(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)
                .shadow(color: .green.opacity(0.3), radius: 8, y: 4)
            }
            .padding()
            .navigationTitle("Auszahlung")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen", role: .cancel, action: onCancel)
                }
            }
        }
    }
}
