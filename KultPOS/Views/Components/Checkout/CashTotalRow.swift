//
//  CashTotalRow.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// Shows the total amount row in the cash payment sheet.
struct CashTotalRow: View {
    let total: Decimal

    var body: some View {
        HStack {
            Text("Betrag")
                .foregroundStyle(.secondary)
            Spacer()
            Text(total.formattedAsPrice)
                .font(.title3.bold())
        }
    }
}
