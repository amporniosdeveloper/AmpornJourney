//
//  SettingsViewModel.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import Foundation
import Observation

@Observable
final class SettingsViewModel {
    private let themeStore: ThemeStore

    var showThemePicker = false
    let appVersion = "1.0.0"

    init(themeStore: ThemeStore = .shared) {
        self.themeStore = themeStore
    }

    var themeLabel: String { themeStore.selectedThemeID.displayName }
    var languageLabel: String { themeStore.selectedLanguage.displayName }
    var selectedThemeID: AppThemeID { themeStore.selectedThemeID }
    var currentPalette: ThemePalette { themeStore.palette }

    func selectTheme(_ id: AppThemeID) {
        themeStore.selectTheme(id)
    }

    func cycleLanguage() {
        themeStore.selectedLanguage =
            themeStore.selectedLanguage == .thai ? .english : .thai
    }
}
