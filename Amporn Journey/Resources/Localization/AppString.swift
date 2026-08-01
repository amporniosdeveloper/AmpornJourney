import Foundation

enum AppStrings {
    enum Key: String {
        // Settings
        case settingsTitle
        case settingsSectionAbout
        case settingsSectionAppInfo
        case settingsSectionAccount
        case settingsLanguage
        case settingsTheme
        case settingsVersion
        case settingsLogout
    }

    static func string(_ key: Key, language: AppLanguage) -> String {
        switch (key, language) {
        case (.settingsTitle, .english): return "Setting"
        case (.settingsTitle, .thai): return "ตั้งค่า"

        case (.settingsSectionAbout, .english): return "ABOUT APP"
        case (.settingsSectionAbout, .thai): return "เกี่ยวกับแอป"

        case (.settingsSectionAppInfo, .english): return "APP INFO"
        case (.settingsSectionAppInfo, .thai): return "ข้อมูลแอป"

        case (.settingsSectionAccount, .english): return "ACCOUNT"
        case (.settingsSectionAccount, .thai): return "บัญชี"

        case (.settingsLanguage, .english): return "Language"
        case (.settingsLanguage, .thai): return "ภาษา"

        case (.settingsTheme, .english): return "Theme"
        case (.settingsTheme, .thai): return "ธีม"

        case (.settingsVersion, .english): return "Version App"
        case (.settingsVersion, .thai): return "เวอร์ชันแอป"

        case (.settingsLogout, .english): return "Logout"
        case (.settingsLogout, .thai): return "ออกจากระบบ"
        }
    }
}
