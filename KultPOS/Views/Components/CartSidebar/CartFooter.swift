//
//  CartFooter.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 02.06.26.
//

import SwiftUI

struct CartFooter: View {
    @Bindable var viewModel: ProductSelectionViewModel
    let onCheckout: () -> Void

    var body: some View {
        VStack {
            HStack {
                Text("Gesamt")
                    .font(.headline)
                Spacer()
                Text(viewModel.total.formattedAsPrice)
                    .font(.title3.bold())
            }

            Button(action: onCheckout) {
                Label("Checkout", systemImage: "arrow.right")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(viewModel.isCartEmpty
                                  ? Color.gray.opacity(0.4)
                                  : Color.green)
                    )
                    .contentShape(.rect(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)
            .shadow(color: viewModel.isCartEmpty
                    ? .clear
                    : .green.opacity(0.3),
                    radius: 8, y: 4)
            .disabled(viewModel.isCartEmpty)
            .animation(.easeInOut(duration: 0.2), value: viewModel.isCartEmpty)
        }
        .padding()
    }
}
