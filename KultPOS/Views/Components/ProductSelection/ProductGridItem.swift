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

    private var palette: TilePalette {
        .forKey(item.name)
    }

    var body: some View {
        Button(action: onTap) {
            VStack {
                Text(item.emoji)
                    .font(.system(size: 36))
                    .frame(height: 40)

                Text(item.name)
                    .font(.subheadline.bold())
                    .foregroundStyle(palette.accent)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)

                Group {
                    if item.isFreeEntry {
                        Text("Betrag eingeben")
                            .lineLimit(1)
                            .foregroundStyle(Color.secondary)
                            .font(.footnote.bold())
                    } else {
                        Text(item.price.formattedAsPrice)
                            .foregroundStyle(palette.accent)
                            .font(.subheadline.bold())
                    }
                }
            }
            .frame(maxWidth: .infinity, minHeight: 110)
            .padding(.vertical)
            .padding(.horizontal, 8)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(palette.fill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(palette.accent.opacity(0.3), lineWidth: 1.5)
            )
            .shadow(color: palette.accent.opacity(0.15), radius: 6, y: 3)
        }
        .buttonStyle(BounceButtonStyle(scaleFactor: 0.92))
        .accessibilityLabel(item.isFreeEntry
                            ? "\(item.name), Betrag eingeben"
                            : "\(item.name), \(item.price.formattedAsPrice)")
    }
}

#Preview {
    let sampleItem = StandItem(name: "Wurstsemmel", price: 4.5, emoji: "🌭")
    return ProductGridItem(item: sampleItem, onTap: {})
        .frame(width: 150, height: 140)
        .padding()
}
