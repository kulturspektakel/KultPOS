//
//  ProductSelectionView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI

struct ProductSelectionView: View {
    @Environment(AppState.self) private var appState
    
    var body: some View {
        Text(appState.selectedBooth.debugDescription)
    }
}

#Preview {
    ProductSelectionView()
        .environment(AppState())
}
