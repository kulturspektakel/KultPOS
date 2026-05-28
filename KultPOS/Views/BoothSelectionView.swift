//
//  BoothSelectionView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI

struct BoothSelectionView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
            HStack {
                Button(action: {
                    appState.selectedBooth = .bar
                    appState.navigationPath.append(Destination.productSelection)
                }) {
                    Text("Bar")
                }
                Button(action: {
                    appState.selectedBooth = .grill
                    appState.navigationPath.append(Destination.productSelection)
                }) {
                    Text("Grill")
                }
            }
    }
}

#Preview {
    NavigationStack {
        BoothSelectionView()
            .environment(AppState())
    }
}
