//
//  ThemeCatalog.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

enum ThemeCatalog {
    static func palette(for id: AppThemeID) -> ThemePalette {
        switch id {
        case .vintage:
            return ThemePalette(
                background: Color(red: 250/255, green: 249/255, blue: 246/255),
                accent: Color(red: 217/255, green: 107/255, blue: 119/255),
                textPrimary: Color(red: 51/255, green: 51/255, blue: 51/255),
                textSecondary: Color(red: 120/255, green: 120/255, blue: 120/255),
                placeholder: Color(red: 180/255, green: 180/255, blue: 180/255),
                fieldBackground: .white,
                fieldBorder: Color(red: 230/255, green: 230/255, blue: 230/255),
                tabInactive: Color(red: 110/255, green: 110/255, blue: 110/255)
            )
        case .pastel:
            return ThemePalette(
                background: Color(red: 245/255, green: 250/255, blue: 247/255),
                accent: Color(red: 126/255, green: 180/255, blue: 156/255),
                textPrimary: Color(red: 45/255, green: 60/255, blue: 55/255),
                textSecondary: Color(red: 110/255, green: 130/255, blue: 120/255),
                placeholder: Color(red: 170/255, green: 185/255, blue: 178/255),
                fieldBackground: .white,
                fieldBorder: Color(red: 220/255, green: 232/255, blue: 226/255),
                tabInactive: Color(red: 120/255, green: 135/255, blue: 128/255)
            )
        case .travelDiary:
            return ThemePalette(
                background: Color(red: 244/255, green: 248/255, blue: 252/255),
                accent: Color(red: 74/255, green: 144/255, blue: 196/255),
                textPrimary: Color(red: 35/255, green: 50/255, blue: 70/255),
                textSecondary: Color(red: 100/255, green: 120/255, blue: 140/255),
                placeholder: Color(red: 165/255, green: 180/255, blue: 195/255),
                fieldBackground: .white,
                fieldBorder: Color(red: 220/255, green: 228/255, blue: 236/255),
                tabInactive: Color(red: 115/255, green: 130/255, blue: 145/255)
            )
        }
    }
}
