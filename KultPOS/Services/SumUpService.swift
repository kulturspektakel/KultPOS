//
//  SumUpService.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 08.06.26.
//

import UIKit
import SumUpSDK

/// Bridges the SumUp SDK's UIKit-based flows for use from SwiftUI.
@MainActor
@Observable
class SumUpService {
    private(set) var isLoggedIn = SumUpSDK.isLoggedIn

    /// Set when a SumUp operation produces a user-facing error. Drive an alert from this.
    var errorMessage: String?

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

    /// Presents the SumUp checkout preferences screen (card reader selection, etc.).
    func presentCheckoutPreferences() {
        guard let viewController = Self.topViewController else { return }

        SumUpSDK.presentCheckoutPreferences(from: viewController, animated: true) { [weak self] success, presentationError in
            print("Did present checkout preferences with success: \(success). Error: \(String(describing: presentationError))")

            guard let safeError = presentationError as NSError? else {
                // No error, nothing else to do.
                return
            }

            print("Error presenting checkout preferences: \(safeError)")

            let message: String
            switch (safeError.domain, safeError.code) {
            case (SumUpSDKErrorDomain, SumUpSDKError.accountNotLoggedIn.rawValue):
                message = "Nicht angemeldet"
            case (SumUpSDKErrorDomain, SumUpSDKError.checkoutInProgress.rawValue):
                message = "Bezahlvorgang läuft bereits"
            default:
                message = "Ein Fehler ist aufgetreten"
            }

            Task { @MainActor in
                self?.errorMessage = message
            }
        }
    }

    /// Initiates a SumUp card checkout for the given total.
    ///
    /// - Parameters:
    ///   - total: The amount to charge.
    ///   - title: An optional description shown on the receipt.
    ///   - completion: Called with `true` on a successful charge, `false` otherwise
    ///     (cancellation, error, or not logged in).
    func requestCheckout(total: Double, title: String?, completion: @escaping (Bool) -> Void) {
        guard let merchantCurrencyCode = SumUpSDK.currentMerchant?.currencyCode else {
            errorMessage = "Nicht angemeldet"
            completion(false)
            return
        }

        guard let viewController = Self.topViewController else {
            completion(false)
            return
        }

        let decimalTotal = NSDecimalNumber(value: total)
        guard decimalTotal != .zero else {
            completion(false)
            return
        }

        let request = CheckoutRequest(
            total: decimalTotal,
            title: title,
            currencyCode: merchantCurrencyCode
        )

        // Skip the receipt screen on success — the POS handles its own flow.
        request.skipScreenOptions = .success

        // Attach a unique foreign transaction ID for API retrieval.
        request.foreignTransactionID = "kultpos-\(ProcessInfo.processInfo.globallyUniqueString)"

        SumUpSDK.checkout(with: request, from: viewController) { [weak self] result, error in
            if let safeError = error as NSError? {
                print("Error during checkout: \(safeError)")

                let message: String
                if safeError.domain == SumUpSDKErrorDomain,
                   safeError.code == SumUpSDKError.accountNotLoggedIn.rawValue {
                    message = "Nicht angemeldet"
                } else {
                    message = "Fehler bei der Kartenzahlung"
                }

                Task { @MainActor in
                    self?.errorMessage = message
                }
                completion(false)
                return
            }

            guard let safeResult = result else {
                print("No error and no result — unexpected state")
                completion(false)
                return
            }

            print("Checkout result transaction: \(String(describing: safeResult.transactionCode))")

            if safeResult.success {
                print("Checkout succeeded")
                completion(true)
            } else {
                print("Checkout cancelled")
                completion(false)
            }
        }

        // Verify checkout was actually started.
        if !SumUpSDK.checkoutInProgress {
            errorMessage = "Kartenzahlung konnte nicht gestartet werden"
            completion(false)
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
