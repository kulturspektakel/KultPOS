//
//  BoothCarousel.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import SwiftUI

struct BoothCarousel: View {
    @Environment(AppState.self) private var appState
    
    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 20) {
                ForEach(appState.stands) { stand in
                    BoothCard(stand: stand) {
                        appState.selectedBooth = stand.stand
                        appState.navigationPath.append(Destination.productSelection)
                    }
                }
            }
            .scrollTargetLayout()
            .padding(.horizontal, 40)
        }
        .scrollTargetBehavior(.viewAligned)
        .scrollIndicators(.hidden)
        .defaultScrollAnchor(.leading)
    }
}

extension BoothCarousel {
    var emptyStateView: some View {
        VStack(spacing: 16) {
            Spacer()

            Image(systemName: "storefront")
                .font(.system(size: 48))
                .foregroundStyle(.tertiary)

            Text("Keine Stände konfiguriert")
                .font(.system(size: 18, weight: .medium, design: .rounded))
                .foregroundStyle(.secondary)

            Text("Überprüfe die stand_config.json")
                .font(.system(size: 14, design: .rounded))
                .foregroundStyle(.tertiary)

            Spacer()
        }
    }

}

#Preview {
    BoothCarousel()
}
