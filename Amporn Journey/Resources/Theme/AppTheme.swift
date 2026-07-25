//
//  AppTheme.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//
import SwiftUI

// MARK: - AppTheme
// enum แบบ namespace — ไม่ต้องสร้าง instance, เรียก AppTheme.Colors.background ได้เลยimport SwiftUI

enum AppTheme {
    enum Colors {
        static var background: Color { ThemeStore.shared.palette.background }
        static var accent: Color { ThemeStore.shared.palette.accent }
        static var textPrimary: Color { ThemeStore.shared.palette.textPrimary }
        static var textSecondary: Color { ThemeStore.shared.palette.textSecondary }
        static var placeholder: Color { ThemeStore.shared.palette.placeholder }
        static var fieldBackground: Color { ThemeStore.shared.palette.fieldBackground }
        static var fieldBorder: Color { ThemeStore.shared.palette.fieldBorder }
        static var tabInactive: Color { ThemeStore.shared.palette.tabInactive }
    }

    // Spacing / Radius / Typography — คงของเดิม
    enum Spacing {
        static let screenHorizontal: CGFloat = 24
        static let section: CGFloat = 24
        static let field: CGFloat = 16
        static let buttonHeight: CGFloat = 52
    }

    enum Radius {
        static let field: CGFloat = 14
        static let button: CGFloat = 14
    }

    enum Typography {
        static let title = Font.system(size: 28, weight: .bold, design: .rounded)
        static let subtitle = Font.system(size: 15, weight: .regular, design: .rounded)
        static let body = Font.system(size: 16, weight: .regular, design: .rounded)
        static let button = Font.system(size: 16, weight: .semibold, design: .rounded)
        static let link = Font.system(size: 14, weight: .medium, design: .rounded)
    }
}
