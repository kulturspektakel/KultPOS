//
//  BoothSelectionView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI

struct BoothSelectionView: View {
    @Environment(AppState.self) private var appState
    @State private var showSettings = false

    var body: some View {
        VStack(spacing: 0) {
            VStack {
//                Text("Sumup Test Account: Kartenzahlung ist noch nicht live!")
//                    .font(.largeTitle)
//                    .foregroundStyle(.red)
                Text("Wähle deinen Stand")
                    .font(.title.bold())
                    .foregroundStyle(.primary)

                Text("Tippe auf einen Stand, um mit dem Verkauf zu starten")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 40)
            .padding(.bottom)

            if appState.stands.isEmpty {
                BoothEmptyState()
            } else {
                BoothCarousel()
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.secondarySystemGroupedBackground))
        .navigationTitle("KultPOS")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Einstellungen", systemImage: "gearshape.fill") {
                    showSettings = true
                }
                .tint(.secondary)
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
        .onAppear {
            if appState.stands.isEmpty {
                appState.loadStands()
            }
        }
    }
}

#Preview {
    let appState = AppState()
    appState.stands = [
        StandConfig(stand: "Grill", emoji: "🔥", items: [
            StandItem(name: "Wurstsemmel", price: 4.5, emoji: "🌭"),
            StandItem(name: "Halsgrat", price: 6.5, emoji: "🥩")
        ]),
        StandConfig(stand: "Bar", emoji: "🍺", items: [
            StandItem(name: "Helles", price: 4.5, emoji: "🍺"),
            StandItem(name: "Wasser", price: 3.0, emoji: "💧")
        ]),
        StandConfig(stand: "Burger", emoji: "🍔", items: [
            StandItem(name: "Classic Burger", price: 8.0, emoji: "🍔")
        ])
    ]

    return NavigationStack {
        BoothSelectionView()
    }
    .environment(appState)
}
