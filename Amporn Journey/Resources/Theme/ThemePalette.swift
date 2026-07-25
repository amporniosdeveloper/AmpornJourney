//
//  ThemePalette.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

struct ThemePalette: Equatable {
    let background: Color
    let accent: Color
    let textPrimary: Color
    let textSecondary: Color
    let placeholder: Color
    let fieldBackground: Color
    let fieldBorder: Color
    let tabInactive: Color

    /// สำหรับแถว Color Palette ใน sheet
    var swatches: [Color] {
        [background, fieldBorder, accent, textSecondary, textPrimary]
    }
}
