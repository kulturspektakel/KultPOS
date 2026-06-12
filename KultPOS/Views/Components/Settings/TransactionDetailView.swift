//
//  TransactionDetailView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 12.06.26.
//

import SwiftUI

/// A sheet presenting the full details of a single logged transaction:
/// its timestamp, total, line items (including free-text entries) and the
/// chosen payment method.
struct TransactionDetailView: View {
    var log: TransactionLog

    @Environment(\.dismiss) private var dismiss

    private var items: [TransactionItem] {
        log.items ?? []
    }

    private var freeValueEntries: [FreeValueEntry] {
        log.freeValueEntries ?? []
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    LabeledContent("Zeitpunkt") {
                        Text(log.timestamp.formatted(date: .long, time: .shortened))
                    }

                    LabeledContent("Zahlungsart") {
                        Text(log.paymentMethod.displayName)
                    }

                    LabeledContent("Gesamt") {
                        Text(log.total.formattedAsPrice)
                            .bold()
                    }
                }

                Section("Artikel") {
                    if items.isEmpty && freeValueEntries.isEmpty {
                        Text("Keine Artikel vorhanden")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(items) { item in
                            TransactionItemRow(
                                name: item.productName,
                                quantity: item.quantity,
                                lineTotal: item.unitPrice * Decimal(item.quantity)
                            )
                        }

                        ForEach(freeValueEntries) { entry in
                            TransactionItemRow(
                                name: entry.reason.isEmpty ? "Freie Eingabe" : entry.reason,
                                quantity: 1,
                                lineTotal: entry.amount,
                                isFreeEntry: true
                            )
                        }
                    }
                }
            }
            .navigationTitle("Transaktion")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Fertig") {
                        dismiss()
                    }
                }
            }
        }
    }
}

/// A single line item within ``TransactionDetailView``, showing the name,
/// quantity and line total of a product or free-text entry.
private struct TransactionItemRow: View {
    var name: String
    var quantity: Int
    var lineTotal: Decimal
    var isFreeEntry: Bool = false

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.body)

                if isFreeEntry {
                    Text("Freie Eingabe")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            Text("\(quantity)×")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(minWidth: 44, alignment: .trailing)

            Text(lineTotal.formattedAsPrice)
                .font(.subheadline)
                .frame(minWidth: 80, alignment: .trailing)
        }
    }
}
