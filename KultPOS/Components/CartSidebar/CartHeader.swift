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
                .font(.system(size: 18, weight: .bold, design: .rounded))
            
            Spacer()
            
            if !isCartEmpty {
                Text("\(totalItemCount)")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(
                        Capsule()
                            .fill(.orange)
                    )
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .animation(.spring(response: 0.3), value: totalItemCount)
    }
}
