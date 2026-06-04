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

    private let gridColumns = [
        GridItem(.adaptive(minimum: 120, maximum: 200), spacing: 12)
    ]

    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 0) {
                // MARK: - Product Grid (2/3)
                productGrid
                    .frame(width: geometry.size.width * 2 / 3)

                // MARK: - Cart Sidebar (1/3)
                CartSidebar(viewModel: viewModel) {
                    appState.navigationPath.append(Destination.checkout)
                }
                .frame(width: geometry.size.width / 3)
            }
        }
        .background(Color(.systemGray6))
        .navigationTitle(appState.selectedBooth?.standName ?? "Produkte")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .onAppear {
            if let booth = appState.selectedBooth {
                viewModel.loadProducts(for: booth)
            }
        }
    }

    // MARK: - Product Grid

    private var productGrid: some View {
        ScrollView {
            LazyVGrid(columns: gridColumns, spacing: 12) {
                ForEach(viewModel.products) { product in
                    ProductGridItem(item: product) {
                            viewModel.addToCart(product)
                    }
                }
            }
            .padding(16)
        }
    }
}

#Preview {
    let appState = AppState()
    appState.selectedBooth = .grill

    return NavigationStack {
        ProductSelectionView()
    }
    .environment(appState)
}
