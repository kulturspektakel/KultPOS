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

    @State private var isPressed = false

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) {
                isPressed = true
            }
            onSelect()

            Task {
                try? await Task.sleep(for: .milliseconds(200))
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    isPressed = false
                }
            }
        }) {
            VStack(spacing: 16) {
                Spacer()

                // Stand Emoji
                Text(stand.emoji)
                    .font(.system(size: 64))
                    .shadow(color: .black.opacity(0.1), radius: 4, y: 2)

                // Stand Name
                Text(stand.stand)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                // Item Count
                Text("\(stand.items.count) Produkte")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.8))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(.white.opacity(0.2))
                    )

                Spacer()
            }
            .frame(width: 260, height: 340)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: stand.gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .strokeBorder(.white.opacity(0.3), lineWidth: 1)
            )
            .shadow(
                color: stand.accentColor.opacity(isPressed ? 0.1 : 0.25),
                radius: isPressed ? 6 : 16,
                y: isPressed ? 2 : 8
            )
            .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(.plain)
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
        .background(Color(.systemGray6))
}
