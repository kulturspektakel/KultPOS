//
//  ProductGridSection.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 12.06.26.
//

import SwiftUI

/// A titled section of selectable product tiles, laid out in an adaptive grid.
struct ProductGridSection: View {
    let title: String
    let items: [StandItem]
    let onSelect: (StandItem) -> Void

    private let columns = [
        GridItem(.adaptive(minimum: 130, maximum: 260))
    ]

    var body: some View {
        if !items.isEmpty {
            VStack(alignment: .leading) {
                Text(title)
                    .font(.title2)
                    .bold()

                LazyVGrid(columns: columns) {
                    ForEach(items.enumerated(), id: \.element.id) { index, item in
                        ProductGridItem(item: item, accentColor: TilePalette.accent(at: index)) {
                            onSelect(item)
                        }
                    }
                }
            }
        }
    }
}
