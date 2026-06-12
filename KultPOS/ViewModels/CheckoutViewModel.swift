//
//  CheckoutViewModel.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import Foundation

@MainActor
@Observable
class CheckoutViewModel {
    var total: Decimal = 0
    var givenAmountText: String = ""
    var showCashOverlay: Bool = false
    var showGutscheinConfirmation: Bool = false
    var showPayoutSheet: Bool = false

    /// Whether the checkout total is a payout to the customer (e.g. from
    /// deposit returns) rather than an amount to be collected.
    var isPayout: Bool {
        total < 0
    }

    /// The amount entered by the customer, parsed from the keypad input.
    var givenAmount: Decimal? {
        let sanitized = givenAmountText.replacing(",", with: ".")
        return Decimal(string: sanitized)
    }

    /// The change to return to the customer. Returns nil if the input is
    /// invalid or insufficient.
    var changeAmount: Decimal? {
        guard let given = givenAmount, given >= total else { return nil }
        return given - total
    }

    /// Whether the given amount is valid and sufficient to cover the total.
    var canConfirmCash: Bool {
        changeAmount != nil
    }

    // MARK: - Keypad Input

    /// Appends a digit character to the entered amount.
    func appendDigit(_ digit: String) {
        // Limit to a reasonable length to prevent overflow
        guard givenAmountText.count < 10 else { return }

        // Don't allow more than 2 decimal places
        if let commaIndex = givenAmountText.firstIndex(of: ",") {
            let decimals = givenAmountText[givenAmountText.index(after: commaIndex)...]
            guard decimals.count < 2 else { return }
        }

        givenAmountText.append(digit)
    }

    /// Appends a decimal comma if one isn't already present.
    func appendComma() {
        guard !givenAmountText.contains(",") else { return }

        if givenAmountText.isEmpty {
            givenAmountText = "0,"
        } else {
            givenAmountText.append(",")
        }
    }

    /// Removes the last character from the entered amount.
    func deleteLastCharacter() {
        guard !givenAmountText.isEmpty else { return }
        givenAmountText.removeLast()
    }

    /// Resets the cash input state for a new transaction.
    func resetCashInput() {
        givenAmountText = ""
    }
}
