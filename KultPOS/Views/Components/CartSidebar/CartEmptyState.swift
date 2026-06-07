//
//  CartEmptyState.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 02.06.26.
//

import SwiftUI

struct CartEmptyState: View {
    var body: some View {
        VStack {
            Spacer()

            Image(systemName: "cart")
                .font(.system(size: 40))
                .foregroundStyle(.gray.opacity(0.3))

            Text("Noch keine Produkte")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text("Tippe auf ein Produkt, um es hinzuzufügen")
                .font(.caption)
                .foregroundStyle(.tertiary)
                .multilineTextAlignment(.center)

            Spacer()
        }
        .padding(.horizontal)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    CartEmptyState()
}
