//
//  ThemePaletteSwatches.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

struct ThemePaletteSwatches: View {
    let colors: [Color]

    var body: some View {
        HStack(spacing: 10) {
            ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
                Circle()
                    .fill(color)
                    .frame(width: 28, height: 28)
                    .overlay(Circle().stroke(AppTheme.Colors.fieldBorder, lineWidth: 1))
            }
            Spacer()
        }
    }
}
