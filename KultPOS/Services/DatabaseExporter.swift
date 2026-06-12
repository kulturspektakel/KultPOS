//
//  DatabaseExporter.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 12.06.26.
//

import Foundation
import SQLite3

/// Produces a complete, single-file copy of the SwiftData SQLite store for export.
///
/// SwiftData opens its store in WAL journal mode, so recent writes live in the
/// `-wal` sidecar until SQLite checkpoints. Sharing only the main `.store` file
/// therefore loses the newest rows. `VACUUM INTO` reads the live committed state
/// (main file plus WAL) through a fresh connection and writes one clean file
/// that contains everything, with no sidecars to ship alongside it.
enum DatabaseExporter {
    enum ExportError: Error {
        case couldNotOpenStore(String)
        case vacuumFailed(String)
    }

    /// Writes a checkpointed copy of `storeURL` into the temporary directory and
    /// returns the destination URL.
    static func exportCopy(of storeURL: URL) throws -> URL {
        let destination = URL.temporaryDirectory
            .appending(path: "KultPOS-\(Date.now.formatted(.iso8601)).sqlite")

        // Start from a clean slate in case a previous export used the same name.
        try? FileManager.default.removeItem(at: destination)

        var database: OpaquePointer?
        guard sqlite3_open_v2(storeURL.path(percentEncoded: false), &database, SQLITE_OPEN_READONLY, nil) == SQLITE_OK else {
            let message = String(cString: sqlite3_errmsg(database))
            sqlite3_close(database)
            throw ExportError.couldNotOpenStore(message)
        }
        defer { sqlite3_close(database) }

        // VACUUM INTO needs the path single-quoted and any quotes escaped.
        let escapedPath = destination.path(percentEncoded: false).replacing("'", with: "''")
        guard sqlite3_exec(database, "VACUUM INTO '\(escapedPath)'", nil, nil, nil) == SQLITE_OK else {
            throw ExportError.vacuumFailed(String(cString: sqlite3_errmsg(database)))
        }

        return destination
    }
}
