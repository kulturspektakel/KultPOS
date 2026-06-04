//
//  CartEmptyState.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 02.06.26.
//

import SwiftUI

struct CartEmptyState: View {
    var body: some View {
            VStack(spacing: 12) {
                Spacer()

                Image(systemName: "cart")
                    .font(.system(size: 40))
                    .foregroundStyle(.gray.opacity(0.3))

                Text("Noch keine Produkte")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)

                Text("Tippe auf ein Produkt, um es hinzuzufügen")
                    .font(.system(size: 13, design: .rounded))
                    .foregroundStyle(.tertiary)
                    .multilineTextAlignment(.center)

                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity)
        }
}

#Preview {
    CartEmptyState()
}
