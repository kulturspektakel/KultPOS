//
//  CashConfirmButton.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// Confirm button for completing the cash transaction.
struct CashConfirmButton: View {
    let canConfirm: Bool
    let onConfirm: () -> Void

    var body: some View {
        Button(action: onConfirm) {
            Label("Bezahlung bestätigen", systemImage: "checkmark.circle.fill")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(canConfirm ? Color.green : Color.gray.opacity(0.4))
                )
                .contentShape(.rect(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .shadow(
            color: canConfirm ? .green.opacity(0.3) : .clear,
            radius: 8, y: 4
        )
        .disabled(!canConfirm)
        .animation(.easeInOut(duration: 0.2), value: canConfirm)
    }
}
