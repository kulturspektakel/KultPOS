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
            VStack(spacing: 12) {
                HStack {
                    Text("Gesamt")
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                    Spacer()
                    Text(Utilities.formattedPrice(viewModel.total))
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                }

                Button(action: onCheckout) {
                    HStack(spacing: 8) {
                        Text("Checkout")
                            .font(.system(size: 18, weight: .bold, design: .rounded))

                        Image(systemName: "arrow.right")
                            .font(.system(size: 16, weight: .bold))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(viewModel.isCartEmpty
                                  ? Color.gray.opacity(0.4)
                                  : Color.green)
                    )
                    .shadow(color: viewModel.isCartEmpty
                            ? .clear
                            : .green.opacity(0.3),
                            radius: 8, y: 4)
                }
                .disabled(viewModel.isCartEmpty)
                .animation(.easeInOut(duration: 0.2), value: viewModel.isCartEmpty)
            }
            .padding(16)
        }
}
