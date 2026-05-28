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
}

enum BoothType: Hashable {
    case bar
    case grill
    case burger
    case craftBeer
}

@Observable
class AppState {
    var selectedBooth: BoothType?
    var navigationPath = NavigationPath()
}
