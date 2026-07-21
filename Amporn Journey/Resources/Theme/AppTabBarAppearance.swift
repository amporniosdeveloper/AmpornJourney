//
//  Untitled.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 21/7/2569 BE.
//
import SwiftUI
import UIKit

enum AppTabBarAppearance {
    static func apply(
        accent: Color = AppTheme.Colors.accent,
        inactive: Color = AppTheme.Colors.tabInactive
    ) {
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()

        let inactiveUI = UIColor(inactive)
        let activeUI = UIColor(accent)

        let normal = appearance.stackedLayoutAppearance.normal
        normal.iconColor = inactiveUI
        normal.titleTextAttributes = [.foregroundColor: inactiveUI]

        let selected = appearance.stackedLayoutAppearance.selected
        selected.iconColor = activeUI
        selected.titleTextAttributes = [.foregroundColor: activeUI]

        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}
