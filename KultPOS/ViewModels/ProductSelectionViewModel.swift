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
    var standardItems: [StandItem] = []
    var isPresentingFreeEntry = false

    var total: Decimal {
        cartItems.reduce(0) { $0 + $1.lineTotal }
    }

    var isCartEmpty: Bool {
        cartItems.isEmpty
    }

    var totalItemCount: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }
    
    func loadProducts(for standName: String) {
        // The stand's own products come from stand_config.json, while the shared
        // built-in items (deposits + free entry) are always shown alongside them
        // in their own section, regardless of what the config contains.
        products = StandConfigService.items(forStand: standName)
        standardItems = StandItem.builtInItems
    }

    /// Adds a unique free-entry line item. Each call appends a new entry; free
    /// entries never merge and have no quantity stepper.
    func addFreeEntry(amount: Decimal, reason: String) {
        let entry = CartEntry(
            id: UUID().uuidString,
            productName: reason,
            emoji: StandItem.freeEntry.emoji,
            unitPrice: amount,
            quantity: 1,
            reason: reason,
            isFreeEntry: true
        )
        cartItems.append(entry)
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
