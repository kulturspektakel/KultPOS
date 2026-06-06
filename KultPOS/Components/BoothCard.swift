//
//  BoothCard.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 04.06.26.
//

import SwiftUI

struct BoothCard: View {
    let stand: StandConfig
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            VStack {
                Spacer()

                Text(stand.emoji)
                    .font(.system(size: 64))
                    .shadow(color: .black.opacity(0.1), radius: 4, y: 2)

                Text(stand.stand)
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text("\(stand.items.count) Produkte")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                    .background(.white.opacity(0.2), in: .capsule)

                Spacer()
            }
            .frame(width: 260, height: 340)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: stand.stand.gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .strokeBorder(.white.opacity(0.3), lineWidth: 1)
            )
            .shadow(color: stand.stand.deepAccentColor.opacity(0.25), radius: 16, y: 8)
        }
        .buttonStyle(BounceButtonStyle())
        .accessibilityLabel("\(stand.stand), \(stand.items.count) Produkte")
    }
}

#Preview {
    let sampleStand = StandConfig(
        stand: "Grill",
        emoji: "🔥",
        items: [
            StandItem(name: "Wurstsemmel", price: 4.5, emoji: "🌭"),
            StandItem(name: "Halsgrat", price: 6.5, emoji: "🥩"),
            StandItem(name: "Steckerlfisch", price: 7.0, emoji: "🐟"),
            StandItem(name: "Grillkäse", price: 5.0, emoji: "🧀")
        ]
    )
    return BoothCard(stand: sampleStand, onSelect: {})
        .padding(40)
}
