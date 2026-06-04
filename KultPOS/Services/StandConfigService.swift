//
//  StandConfigService.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 28.05.26.
//

import Foundation

struct StandConfigService {

    static func loadStands() -> [StandConfig] {
        guard let url = Bundle.main.url(forResource: "stand_config", withExtension: "json") else {
            print("⚠️ stand_config.json nicht im Bundle gefunden")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let stands = try JSONDecoder().decode([StandConfig].self, from: data)
            return stands
        } catch {
            print("⚠️ Fehler beim Laden der stand_config.json: \(error)")
            return []
        }
    }

    static func items(forStand standName: String) -> [StandItem] {
        let stands = loadStands()
        return stands.first(where: { $0.stand == standName })?.items ?? []
    }
}
