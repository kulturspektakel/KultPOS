//
//  KultPOSApp.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI
import SwiftData

@main
struct KultPOSApp: App {
    @State private var appState = AppState()
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            FreeValueEntry.self,
            TransactionLog.self,
            TransactionItem.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $appState.navigationPath) {
                BoothSelectionView()
                    .navigationDestination(for: Destination.self) { destination in
                        switch destination {
                        case .productSelection:
                            ProductSelectionView()
                        case .checkout:
                            CheckoutView()
                        }
                    }
            }
            .environment(appState)
        }
        .modelContainer(sharedModelContainer)
    }
}
