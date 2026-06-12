//
//  ProductGrid.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

struct ProductGrid: View {
    @Bindable var viewModel: ProductSelectionViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                ProductGridSection(title: "Produkte", items: viewModel.products) { product in
                    viewModel.addToCart(product)
                }

                ProductGridSection(title: "Standard", items: viewModel.standardItems) { product in
                    if product.isFreeEntry {
                        viewModel.isPresentingFreeEntry = true
                    } else {
                        viewModel.addToCart(product)
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    let appState = AppState()
    appState.selectedBooth = "Grill"

    return NavigationStack {
        ProductGrid(viewModel: ProductSelectionViewModel())
    }
    .environment(appState)
}
