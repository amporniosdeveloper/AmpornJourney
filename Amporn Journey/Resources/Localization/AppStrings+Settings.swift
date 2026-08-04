//
//  AppStrings+Settings.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 2/8/2569 BE.
//
import Foundation

private enum SettingsLanguage {
    static let byKey: [AppStrings.Key: (thai: String, english: String)] = [
        .settingsTitle: ("ตั้งค่า", "Setting"),
        .settingsSectionAbout: ("เกี่ยวกับแอป", "ABOUT APP"),
        .settingsSectionAppInfo: ("ข้อมูลแอป", "APP INFO"),
        .settingsSectionAccount: ("บัญชี", "ACCOUNT"),
        .settingsLanguage: ("ภาษา", "Language"),
        .settingsTheme: ("ธีม", "Theme"),
        .settingsVersion: ("เวอร์ชันแอป", "Version App"),
        .settingsLogout: ("ออกจากระบบ", "Logout")
    ]
}

extension AppStrings {
    static func settingsString(_ key: Key, language: AppLanguage) -> String? {
        guard let pair = SettingsLanguage.byKey[key] else { return nil }
        return language == .thai ? pair.thai : pair.english
    }
}
