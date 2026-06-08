//
//  SumUpService.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 08.06.26.
//

import UIKit
import SumUpSDK

/// Bridges the SumUp SDK's UIKit-based login flow for use from SwiftUI.
@MainActor
@Observable
class SumUpService {
    private(set) var isLoggedIn = SumUpSDK.isLoggedIn

    /// Presents the SumUp login view controller from the topmost presented view controller.
    func presentLogin() {
        guard let viewController = Self.topViewController else { return }

        SumUpSDK.presentLogin(from: viewController, animated: true) { [weak self] success, error in
            print("Did present login with success: \(success). Error: \(String(describing: error))")

            Task { @MainActor in
                self?.isLoggedIn = SumUpSDK.isLoggedIn
            }

            guard error == nil else {
                // Errors are handled within the SDK, there should be no need
                // for the app to display any error message.
                return
            }
        }
    }

    /// Resolves the topmost presented `UIViewController` in the current window scene.
    private static var topViewController: UIViewController? {
        guard let windowScene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first,
              let rootVC = windowScene.windows.first?.rootViewController else {
            return nil
        }

        var topVC = rootVC
        while let presented = topVC.presentedViewController {
            topVC = presented
        }
        return topVC
    }
}
