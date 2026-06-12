//
//  NumericKeypad.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// A fixed numeric keypad with digits 0–9, comma, and delete.
struct NumericKeypad: View {
    @Bindable var viewModel: CheckoutViewModel

    private let columns = Array(repeating: GridItem(.flexible()), count: 3)

    var body: some View {
        LazyVGrid(columns: columns) {
            ForEach(Self.keys, id: \.self) { key in
                KeypadButton(key: key) {
                    handleKeyPress(key)
                }
            }
        }
    }

    private static let keys = [
        "1", "2", "3",
        "4", "5", "6",
        "7", "8", "9",
        ",", "0", "delete"
    ]

    private func handleKeyPress(_ key: String) {
        switch key {
        case "delete":
            viewModel.deleteLastCharacter()
        case ",":
            viewModel.appendComma()
        default:
            viewModel.appendDigit(key)
        }
    }
}

/// A single key on the numeric keypad.
struct KeypadButton: View {
    let key: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Group {
                if key == "delete" {
                    Label("Löschen", systemImage: "delete.backward")
                        .labelStyle(.iconOnly)
                } else {
                    Text(key)
                }
            }
            .font(.title2.bold())
            .frame(maxWidth: .infinity)
            .padding(.vertical)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(.fill.quinary)
            )
            .contentShape(.rect(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
