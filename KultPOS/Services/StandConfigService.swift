//
//  StandConfigService.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation
import OSLog

struct StandConfigService {

    static func loadStands() -> [StandConfig] {
        guard let url = Bundle.main.url(forResource: "stand_config", withExtension: "json") else {
            Logger.standConfig.warning("stand_config.json nicht im Bundle gefunden")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let stands = try JSONDecoder().decode([StandConfig].self, from: data)
            return stands
        } catch {
            Logger.standConfig.error("Fehler beim Laden der stand_config.json: \(error, privacy: .public)")
            return []
        }
    }

    static func items(forStand standName: String) -> [StandItem] {
        let stands = loadStands()
        return stands.first(where: { $0.stand == standName })?.items ?? []
    }
}
