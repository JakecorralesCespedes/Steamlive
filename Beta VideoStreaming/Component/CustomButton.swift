//
//  CustomButton.swift
//  Beta VideoStreaming
//
//  Created by Eddie Ponce on 2/24/25.
//

import SwiftUI

struct CustomButton: View {
    var title: String
    var colors: [Color]

    var body: some View {
        Text(title)
            .font(.headline)
            .foregroundColor(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(LinearGradient(gradient: Gradient(colors: colors), startPoint: .leading, endPoint: .trailing))
            .cornerRadius(10)
            .shadow(radius: 5)
    }
}
