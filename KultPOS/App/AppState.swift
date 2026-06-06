//
//  AppState.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 26.05.26.
//

import Foundation
import SwiftUI

enum Destination: Hashable {
    case productSelection
    case checkout
}

@MainActor
@Observable
class AppState {
    var selectedBooth: String?
    var navigationPath = NavigationPath()
    var stands: [StandConfig] = []

    func loadStands() {
        stands = StandConfigService.loadStands()
    }
}
