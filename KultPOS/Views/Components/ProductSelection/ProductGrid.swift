//
//  ProductGrid.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

struct ProductGrid: View {
    @Bindable var viewModel: ProductSelectionViewModel
    
    private let columns = [
        GridItem(.adaptive(minimum: 120, maximum: 200))
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns) {
                ForEach(viewModel.products) { product in
                    ProductGridItem(item: product) {
                        if product.isFreeEntry {
                            viewModel.isPresentingFreeEntry = true
                        } else {
                            viewModel.addToCart(product)
                        }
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
