//
//  CartRow.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 02.06.26.
//

import SwiftUI

struct CartRow: View {
    @Bindable var viewModel: ProductSelectionViewModel
    let entry: CartEntry

    var body: some View {
        VStack(spacing: 6) {
            HStack {
                Text(entry.emoji)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 2) {
                    Text(entry.productName)
                        .font(.subheadline.bold())
                        .lineLimit(1)

                    if entry.isFreeEntry {
                        Text("Freie Eingabe")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                Text(entry.lineTotal.formattedAsPrice)
                    .font(.subheadline.bold())
                    .foregroundStyle(.primary)
            }

            // Free entries are unique and have a fixed amount, so they have no
            // quantity stepper. They can still be removed via swipe-to-delete.
            if !entry.isFreeEntry {
                HStack {
                    Spacer()

                    HStack(spacing: 0) {
                        Button {
                            withAnimation(.spring(response: 0.3)) {
                                viewModel.decrementQuantity(for: entry)
                            }
                        } label: {
                            Label("Weniger", systemImage: "minus")
                                .labelStyle(.iconOnly)
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                                .frame(width: 32, height: 32)
                                .background(.orange.opacity(0.8), in: .circle)
                        }
                        .buttonStyle(.plain)

                        Text("\(entry.quantity)")
                            .font(.callout.bold())
                            .frame(width: 36)
                            .contentTransition(.numericText())
                            .multilineTextAlignment(.center)

                        Button {
                            withAnimation(.spring(response: 0.3)) {
                                viewModel.incrementQuantity(for: entry)
                            }
                        } label: {
                            Label("Mehr", systemImage: "plus")
                                .labelStyle(.iconOnly)
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                                .frame(width: 32, height: 32)
                                .background(.orange, in: .circle)
                        }
                        .buttonStyle(.plain)
                    }

                    Spacer()
                }
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 8)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(uiColor: .secondarySystemBackground))
        )
    }
}
