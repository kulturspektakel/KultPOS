//
//  FreeEntryViewModel.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 10.06.26.
//

import Foundation

@MainActor
@Observable
class FreeEntryViewModel {
    var amountText: String = ""
    var reason: String = ""

    /// The entered amount, parsed from the text input. `nil` if unparseable.
    var amount: Decimal? {
        let sanitized = amountText.replacing(",", with: ".")
        return Decimal(string: sanitized)
    }

    /// The reason with surrounding whitespace removed.
    var trimmedReason: String {
        reason.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Whether the amount is a positive euro value with at most two decimals.
    var isAmountValid: Bool {
        guard let amount, amount > 0 else { return false }

        let sanitized = amountText.replacing(",", with: ".")
        if let separatorIndex = sanitized.firstIndex(of: ".") {
            let decimals = sanitized[sanitized.index(after: separatorIndex)...]
            guard decimals.count <= 2 else { return false }
        }
        return true
    }

    /// Whether a non-empty reason was provided.
    var isReasonValid: Bool {
        !trimmedReason.isEmpty
    }

    /// Whether the entry can be added to the cart. Both fields are required.
    var canSubmit: Bool {
        isAmountValid && isReasonValid
    }

    /// Clears the input for the next free entry.
    func reset() {
        amountText = ""
        reason = ""
    }
}
