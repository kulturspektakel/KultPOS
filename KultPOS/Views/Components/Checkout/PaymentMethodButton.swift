//
//  PaymentMethodButton.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 06.06.26.
//

import SwiftUI

/// A single large payment method button with an icon and label.
struct PaymentMethodButton: View {
    let title: String
    let systemImage: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(title, systemImage: systemImage, action: action)
            .labelStyle(PaymentMethodLabelStyle())
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.vertical)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(color.gradient)
            )
            .shadow(color: color.opacity(0.3), radius: 12, y: 6)
            .buttonStyle(.plain)
    }
}

/// Custom label style that stacks the icon above the title for payment buttons.
private struct PaymentMethodLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack {
            configuration.icon
                .font(.largeTitle)
                .padding(.bottom, 4)

            configuration.title
                .font(.title2.bold())
        }
        .padding()
    }
}
