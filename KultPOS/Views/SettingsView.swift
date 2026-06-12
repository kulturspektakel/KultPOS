//
//  SettingsView.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import SwiftUI
import SwiftData
import OSLog

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \TransactionLog.timestamp, order: .reverse) private var logs: [TransactionLog]
    @Environment(SumUpService.self) private var sumUpService
    @State private var selectedLog: TransactionLog?
    @State private var exportURL: URL?

    /// The URL of the SwiftData SQLite store file.
    private var databaseURL: URL? {
        modelContext.container.configurations.first?.url
    }

    /// Builds a complete, checkpointed copy of the store for export. The live
    /// store keeps recent writes in its `-wal` sidecar, so sharing the raw file
    /// would omit the newest transactions.
    private func prepareExport() {
        guard let databaseURL else { return }
        do {
            try? modelContext.save()
            exportURL = try DatabaseExporter.exportCopy(of: databaseURL)
        } catch {
            Logger.database.error("Database export failed: \(error)")
        }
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
                    if let exportURL {
                        ShareLink(
                            item: exportURL,
                            preview: SharePreview("KultPOS Datenbank")
                        ) {
                            Label("Datenbank exportieren", systemImage: "square.and.arrow.up")
                        }
                    } else {
                        Label("Export wird vorbereitet …", systemImage: "square.and.arrow.up")
                            .foregroundStyle(.secondary)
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
                // Reflect a login restored from the Keychain after SDK setup.
                sumUpService.refreshLoginState()
                // Build a complete, checkpointed copy for export.
                prepareExport()
            }
        }
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: TransactionLog.self, inMemory: true)
        .environment(SumUpService())
}
