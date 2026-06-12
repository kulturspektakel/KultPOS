//
//  KultPOSApp.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI
import SwiftData
import SumUpSDK

@main
struct KultPOSApp: App {
    @State private var appState = AppState()
    @State private var sumUpService: SumUpService

    init() {
        // Set up the SDK before anything reads its login state, so a session
        // restored from the Keychain is reported correctly on launch.
        SumUpSDK.setup(affiliateKey: "REMOVED-AFFILIATE-KEY")
        _sumUpService = State(initialValue: SumUpService())
    }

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
            // Schema migration failed — delete the incompatible store and retry.
//            let storeURL = modelConfiguration.url
//            let related = [
//                storeURL,
//                storeURL.appendingPathExtension("wal"),
//                storeURL.appendingPathExtension("shm")
//            ]
//            for url in related {
//                try? FileManager.default.removeItem(at: url)
//            }

            do {
                return try ModelContainer(for: schema, configurations: [modelConfiguration])
            } catch {
                fatalError("Could not create ModelContainer: \(error)")
            }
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
            .environment(sumUpService)
        }
        .modelContainer(sharedModelContainer)
    }
}

extension ModelContext {
    var sqliteCommand: String {
        if let url = container.configurations.first?.url.path(percentEncoded: false) {
            "sqlite3 \"\(url)\""
        } else {
            "No SQLite database found."
        }
    }
}
