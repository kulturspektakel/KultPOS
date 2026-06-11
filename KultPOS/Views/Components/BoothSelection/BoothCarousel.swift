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

#Preview {
    let appState = AppState()
    appState.stands = [
        StandConfig(stand: "Grill", emoji: "🔥", items: [
            StandItem(name: "Wurstsemmel", price: 4.5, emoji: "🌭")
        ]),
        StandConfig(stand: "Bar", emoji: "🍺", items: [
            StandItem(name: "Helles", price: 4.5, emoji: "🍺")
        ])
    ]

    return BoothCarousel()
        .environment(appState)
}
