//
//  ProductSelectionView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI

struct ProductSelectionView: View {
    @Environment(AppState.self) private var appState
    @State private var viewModel = ProductSelectionViewModel()
    @State private var freeEntryViewModel = FreeEntryViewModel()

    var body: some View {
        HStack(spacing: 0) {
            ProductGrid(viewModel: viewModel)
                .containerRelativeFrame(.horizontal) { width, _ in
                    width * 2 / 3
                }

            CartSidebar(viewModel: viewModel) {
                appState.checkoutTotal = viewModel.total
                appState.checkoutCartItems = viewModel.cartItems
                appState.clearCart = viewModel.clearCart
                appState.navigationPath.append(Destination.checkout)
            }
            .containerRelativeFrame(.horizontal) { width, _ in
                width / 3
            }
        }
        .background(Color(.secondarySystemGroupedBackground))
        .navigationTitle(appState.selectedBooth ?? "Produkte")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .sheet(isPresented: $viewModel.isPresentingFreeEntry, onDismiss: freeEntryViewModel.reset) {
            FreeEntrySheet(viewModel: freeEntryViewModel) { amount, reason in
                viewModel.addFreeEntry(amount: amount, reason: reason)
            }
        }
        .onAppear {
            if let standName = appState.selectedBooth {
                viewModel.loadProducts(for: standName)
            }
        }
    }
}

#Preview {
    let appState = AppState()
    appState.selectedBooth = "Grill"

    return NavigationStack {
        ProductSelectionView()
    }
    .environment(appState)
}
