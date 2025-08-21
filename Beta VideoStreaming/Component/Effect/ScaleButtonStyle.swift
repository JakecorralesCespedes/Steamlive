//
//  ScaleButtonStyle.swift
//  Beta VideoStreaming
//
//  Created by Jake Abdiel Corrales Cespedes on 2/25/25.
//
import SwiftUI

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0) // Reduce tamaño al presionar
            .animation(.spring(), value: configuration.isPressed)
    }
}
