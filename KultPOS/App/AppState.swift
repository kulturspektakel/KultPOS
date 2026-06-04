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

enum BoothType: Hashable {
    case bar
    case grill
    case burger
    case craftBeer

    var standName: String {
        switch self {
        case .bar: "Bar"
        case .grill: "Grill"
        case .burger: "Burger"
        case .craftBeer: "Craft Beer"
        }
    }
}

@Observable
class AppState {
    var selectedBooth: BoothType?
    var navigationPath = NavigationPath()
}
