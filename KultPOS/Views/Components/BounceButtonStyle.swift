//
//  BounceButtonStyle.swift
//  KultPOS
//
//  Created by Gabriel Knoll on 05.06.26.
//

import SwiftUI

/// A reusable button style that applies a spring scale animation on press.
struct BounceButtonStyle: ButtonStyle {
    var scaleFactor: Double = 0.95

    func makeBody(configuration: Configuration) -> some View {
        BounceButtonContainer(configuration: configuration, scaleFactor: scaleFactor)
    }
}

private struct BounceButtonContainer: View {
    let configuration: ButtonStyle.Configuration
    let scaleFactor: Double
    
    @State private var scale: Double = 1.0
    
    var body: some View {
        configuration.label
            .scaleEffect(scale)
            .onChange(of: configuration.isPressed) { oldValue, newValue in
                if newValue {
                    withAnimation(.spring(response: 0.15, dampingFraction: 0.6)) {
                        scale = scaleFactor
                    }
                } else {
                    Task {
                        //short delay so that every tap animates
                        try? await Task.sleep(for: .milliseconds(100))
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            scale = 1.0
                        }
                    }
                }
            }
    }
}
