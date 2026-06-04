//
//  ProductGridItem.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI

struct ProductGridItem: View {
    let item: StandItem
    let onTap: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.25, dampingFraction: 0.5)) {
                isPressed = true
            }
            onTap()
            isPressed = false
        }) {
            VStack(spacing: 8) {
                Text(item.emoji)
                    .font(.system(size: 36))
                    .frame(height: 40)

                Text(item.name)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)

                Text(Utilities.formattedPrice(item.price))
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(item.accentColor)
            }
            .frame(maxWidth: .infinity, minHeight: 110)
            .padding(.vertical, 12)
            .padding(.horizontal, 8)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(item.pastelColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(item.accentColor.opacity(0.3), lineWidth: 1.5)
            )
            .scaleEffect(isPressed ? 0.92 : 1.0)
            .shadow(color: item.accentColor.opacity(0.15), radius: isPressed ? 2 : 6, y: isPressed ? 1 : 3)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(item.name), \(Utilities.formattedPrice(item.price))")
    }
}



#Preview {
    let sampleItem = StandItem(name: "Wurstsemmel", price: 4.5, emoji: "🌭")
    return ProductGridItem(item: sampleItem, onTap: {})
        .frame(width: 150, height: 140)
        .padding()
}
