//
//  SettingsView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \TransactionLog.timestamp, order: .reverse) private var logs: [TransactionLog]
    @State private var sumUpService = SumUpService()
    @State private var selectedLog: TransactionLog?

    /// The URL of the SwiftData SQLite store file.
    private var databaseURL: URL? {
        modelContext.container.configurations.first?.url
    }

    var body: some View {
        NavigationStack {
            List {
                Section("SumUp") {
                    if sumUpService.isLoggedIn {
                        Label("Angemeldet", systemImage: "checkmark.circle.fill")
                            .foregroundStyle(.green)

                        Button("Konfiguration", systemImage: "gearshape") {
                            sumUpService.presentCheckoutPreferences()
                        }
                    } else {
                        Button("Anmelden", systemImage: "person.crop.circle") {
                            sumUpService.presentLogin()
                        }
                    }
                }

                Section("Datenbank") {
                    if let url = databaseURL {
                        ShareLink(
                            item: url,
                            preview: SharePreview("KultPOS Datenbank")
                        ) {
                            Label("Datenbank exportieren", systemImage: "square.and.arrow.up")
                        }
                    }
                }

                Section("Transaktionsprotokoll (\(logs.count))") {
                    if logs.isEmpty {
                        Text("Keine Transaktionen vorhanden")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                    } else {
                        ForEach(logs.enumerated(), id: \.element.id) { index, log in
                            Button {
                                selectedLog = log
                            } label: {
                                TransactionLogRow(
                                    logID: logs.count - index,
                                    log: log
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .navigationTitle("Einstellungen")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Fertig") {
                        dismiss()
                    }
                }
            }
            .alert("SumUp Fehler", isPresented: Binding(
                get: { sumUpService.errorMessage != nil },
                set: { if !$0 { sumUpService.errorMessage = nil } }
            )) {
                Button("OK") {
                    sumUpService.errorMessage = nil
                }
            } message: {
                if let message = sumUpService.errorMessage {
                    Text(message)
                }
            }
            .sheet(item: $selectedLog) { log in
                TransactionDetailView(log: log)
            }
            .onAppear {
                // Flush pending writes so the exported database is up to date.
                try? modelContext.save()
            }
        }
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: TransactionLog.self, inMemory: true)
}
