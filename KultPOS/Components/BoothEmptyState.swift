//
//  BoothEmptyState.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import SwiftUI

/// Placeholder shown when no stands are configured in stand_config.json.
struct BoothEmptyState: View {
    var body: some View {
        VStack {
            Spacer()

            Image(systemName: "storefront")
                .font(.system(size: 48))
                .foregroundStyle(.tertiary)

            Text("Keine Stände konfiguriert")
                .font(.headline)
                .foregroundStyle(.secondary)

            Text("Überprüfe die stand_config.json")
                .font(.caption)
                .foregroundStyle(.tertiary)

            Spacer()
        }
    }
}

#Preview {
    BoothEmptyState()
}
