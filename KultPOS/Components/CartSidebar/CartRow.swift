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
                
                Text(entry.productName)
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .lineLimit(1)
                
                Spacer()
                
                Text(Utilities.formattedPrice(entry.lineTotal))
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
            }
            
            HStack {
                Spacer()
                
                // Quantity Controls
                HStack(spacing: 0) {
                    //Decrement Quantity
                    Button {
                        withAnimation(.spring(response: 0.3)) {
                            viewModel.decrementQuantity(for: entry)
                        }
                    } label: {
                        Image(systemName: "minus")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 32, height: 32)
                            .background(Circle().fill(.orange.opacity(0.8)))
                    }
                    .buttonStyle(.plain)
                    
                    //Product Quantity Text
                    Text("\(entry.quantity)")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .frame(width: 36)
                        .contentTransition(.numericText())
                    
                    //Increment Quantity
                    Button {
                        withAnimation(.spring(response: 0.3)) {
                            viewModel.incrementQuantity(for: entry)
                        }
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 32, height: 32)
                            .background(Circle().fill(.orange))
                    }
                    .buttonStyle(.plain)
                }
                
                Spacer()
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 8)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(.systemGray6))
        )
    }
}
