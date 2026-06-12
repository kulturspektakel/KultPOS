//
//  TotalDisplay.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// Prominently displays the total amount to be paid.
struct TotalDisplay: View {
    let total: Decimal

    var body: some View {
        VStack {
            Text("Zu zahlen")
                .font(.title3)
                .foregroundStyle(.secondary)

            Text(total.formattedAsPrice)
                .font(.largeTitle.bold().width(.expanded))
                .contentTransition(.numericText())
        }
    }
}
