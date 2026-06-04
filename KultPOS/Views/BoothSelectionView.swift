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
            // MARK: - Header Area
            VStack(spacing: 8) {
                Text("Wähle deinen Stand")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)

                Text("Tippe auf einen Stand, um mit dem Verkauf zu starten")
                    .font(.system(size: 16, design: .rounded))
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 40)
            .padding(.bottom, 32)

            // MARK: - Booth Carousel
            if appState.stands.isEmpty {
                BoothCarousel().emptyStateView
            } else {
                BoothCarousel()
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGray6))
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
            StandItem(name: "Halsgrat", price: 6.5, emoji: "🥩"),
            StandItem(name: "Steckerlfisch", price: 7.0, emoji: "🐟"),
            StandItem(name: "Grillkäse", price: 5.0, emoji: "🧀")
        ]),
        StandConfig(stand: "Bar", emoji: "🍺", items: [
            StandItem(name: "Helles", price: 4.5, emoji: "🍺"),
            StandItem(name: "Wasser", price: 3.0, emoji: "💧"),
            StandItem(name: "Spezi", price: 4.0, emoji: "🥤")
        ]),
        StandConfig(stand: "Burger", emoji: "🍔", items: [
            StandItem(name: "Classic Burger", price: 8.0, emoji: "🍔"),
            StandItem(name: "Cheeseburger", price: 8.5, emoji: "🧀")
        ]),
        StandConfig(stand: "Cocktails", emoji: "🍹", items: [
            StandItem(name: "Aperol Spritz", price: 7.0, emoji: "🍊"),
            StandItem(name: "Hugo", price: 7.0, emoji: "🌿")
        ]),
        StandConfig(stand: "Kaffee & Kuchen", emoji: "☕", items: [
            StandItem(name: "Kaffee", price: 3.0, emoji: "☕"),
            StandItem(name: "Cappuccino", price: 3.5, emoji: "🤎"),
            StandItem(name: "Kuchen", price: 3.5, emoji: "🍰")
        ])
    ]

    return NavigationStack {
        BoothSelectionView()
    }
    .environment(appState)
}
