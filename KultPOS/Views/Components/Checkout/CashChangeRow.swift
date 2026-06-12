//
//  CashChangeRow.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// Displays the computed change amount to return to the customer.
struct CashChangeRow: View {
    let changeAmount: Decimal?

    var body: some View {
        HStack {
            Text("Rückgeld")
                .font(.headline)
            Spacer()
            if let change = changeAmount {
                Text(change.formattedAsPrice)
                    .font(.title.bold())
                    .foregroundStyle(.green)
                    .contentTransition(.numericText())
            } else {
                Text("—")
                    .font(.title.bold())
                    .foregroundStyle(.secondary)
            }
        }
    }
}
