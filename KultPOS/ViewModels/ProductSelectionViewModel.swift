//
//  ProductSelectionViewModel.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import SwiftUI

@MainActor
@Observable
class ProductSelectionViewModel {
    var cartItems: [CartEntry] = []
    var products: [StandItem] = []

    var total: Double {
        cartItems.reduce(0) { $0 + $1.lineTotal }
    }

    var isCartEmpty: Bool {
        cartItems.isEmpty
    }

    var totalItemCount: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }
    
    func loadProducts(for standName: String) {
        // Append the shared deposit items so they appear in every stand's
        // selection, regardless of what stand_config.json contains.
        products = StandConfigService.items(forStand: standName) + StandItem.depositItems
    }

    func addToCart(_ product: StandItem) {
        if let index = cartItems.firstIndex(where: { $0.id == product.name }) {
            cartItems[index].quantity += 1
        } else {
            let entry = CartEntry(
                id: product.name,
                productName: product.name,
                emoji: product.emoji,
                unitPrice: product.price,
                quantity: 1
            )
            cartItems.append(entry)
        }
    }

    func incrementQuantity(for entry: CartEntry) {
        if let index = cartItems.firstIndex(where: { $0.id == entry.id }) {
            cartItems[index].quantity += 1
        }
    }

    func decrementQuantity(for entry: CartEntry) {
        if let index = cartItems.firstIndex(where: { $0.id == entry.id }) {
            if cartItems[index].quantity > 1 {
                cartItems[index].quantity -= 1
            } else {
                cartItems.remove(at: index)
            }
        }
    }

    func removeFromCart(_ entry: CartEntry) {
        cartItems.removeAll(where: { $0.id == entry.id })
    }

    func removeItems(at offsets: IndexSet) {
        cartItems.remove(atOffsets: offsets)
    }

    func clearCart() {
        cartItems.removeAll()
    }
}
