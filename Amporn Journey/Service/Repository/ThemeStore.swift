//
//  ThemeStore.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import Foundation
import Observation
import SwiftUI

@Observable
final class ThemeStore {
    static let shared = ThemeStore()
    private let themeKey = "app.theme.id"
    private let languageKey = "app.language.id"

    var selectedThemeID: AppThemeID {
        didSet {
            UserDefaults.standard.set(selectedThemeID.rawValue, forKey: themeKey)
        }
    }

    var selectedLanguage: AppLanguage {
        didSet {
            UserDefaults.standard.set(selectedLanguage.rawValue, forKey: languageKey)
        }
    }

    var palette: ThemePalette {
        ThemeCatalog.palette(for: selectedThemeID)
    }

    private init() {
        if let raw = UserDefaults.standard.string(forKey: themeKey),
           let id = AppThemeID(rawValue: raw) {
            selectedThemeID = id
        } else {
            selectedThemeID = .vintage
        }

        if let raw = UserDefaults.standard.string(forKey: languageKey),
           let language = AppLanguage(rawValue: raw) {
            selectedLanguage = language
        } else {
            selectedLanguage = .thai
        }
    }

    func selectTheme(_ id: AppThemeID) {
        selectedThemeID = id
    }
    
    func text(_ key: AppStrings.Key) -> String {
        AppStrings.string(key, language: selectedLanguage)
    }
}
