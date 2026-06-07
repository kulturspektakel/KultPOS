//
//  AmountDisplay.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// Displays the currently entered amount from the keypad.
struct AmountDisplay: View {
    let text: String

    var body: some View {
        VStack(alignment: .leading) {
            Text("Gegebener Betrag")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(text.isEmpty ? "0,00 €" : "\(text) €")
                .font(.title.bold())
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(.background)
                )
                .foregroundStyle(text.isEmpty ? .tertiary : .primary)
                .contentTransition(.numericText())
        }
    }
}
