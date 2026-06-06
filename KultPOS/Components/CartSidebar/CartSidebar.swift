//
//  CartSidebar.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import SwiftUI

struct CartSidebar: View {
    @Bindable var viewModel: ProductSelectionViewModel
    let onCheckout: () -> Void

    var body: some View {
        VStack(spacing: 0) {

            CartHeader(isCartEmpty: viewModel.isCartEmpty,
                       totalItemCount: viewModel.totalItemCount)

            Divider()

            // MARK: - Cart Items List
            if viewModel.isCartEmpty {
                CartEmptyState()
            } else {
                List {
                    ForEach(viewModel.cartItems) { entry in
                        CartRow(viewModel: viewModel, entry: entry)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 4, leading: 12, bottom: 4, trailing: 12))
                    }
                    .onDelete { offsets in
                        withAnimation {
                            viewModel.removeItems(at: offsets)
                        }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }

            Divider()

            // MARK: - Footer
            CartFooter(viewModel: viewModel, onCheckout: onCheckout)
        }
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.08), radius: 12, x: -2, y: 0)
        )
    }    
}

#Preview {
    let vm = ProductSelectionViewModel()
    vm.cartItems = [
        CartEntry(id: "Wurstsemmel", productName: "Wurstsemmel", emoji: "🌭", unitPrice: 4.5, quantity: 2),
        CartEntry(id: "Helles", productName: "Helles", emoji: "🍺", unitPrice: 4.5, quantity: 1)
    ]
    return CartSidebar(viewModel: vm, onCheckout: {})
        .frame(width: 320, height: 600)
        .padding()
        .background(Color(.systemGray5))
}
