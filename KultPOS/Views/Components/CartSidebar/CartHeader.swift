//
//  CartHeader.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 02.06.26.
//

import SwiftUI

struct CartHeader: View {
    let isCartEmpty: Bool
    let totalItemCount: Int

    var body: some View {
        HStack {
            Image(systemName: "cart.fill")
                .font(.title3)
                .foregroundStyle(.orange)

            Text("Warenkorb")
                .font(.headline)

            Spacer()

            if !isCartEmpty {
                Text("\(totalItemCount)")
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(.orange, in: .capsule)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal)
        .padding(.vertical)
        .animation(.spring(response: 0.3), value: totalItemCount)
    }
}
