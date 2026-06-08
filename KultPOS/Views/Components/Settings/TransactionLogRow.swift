//
//  TransactionLogRow.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 08.06.26.
//

import SwiftUI

/// A single row in the transaction log list, displaying the sequential log ID,
/// stand name, total amount, and timestamp.
struct TransactionLogRow: View {
    var logID: Int
    var log: TransactionLog

    var body: some View {
        HStack {
            Text("#\(logID)")
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
                .frame(minWidth: 44, alignment: .leading)

            Text(log.standID)
                .font(.subheadline)

            Spacer()

            Text(log.total.formattedAsPrice)
                .font(.subheadline)
                .bold()

            Text(log.timestamp.formatted(date: .abbreviated, time: .shortened))
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(minWidth: 120, alignment: .trailing)
        }
    }
}
