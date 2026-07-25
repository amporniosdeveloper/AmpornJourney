//
//  RootView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
struct RootView: View {
    @State private var authViewModel = AuthViewModel()
    @State private var themeStore = ThemeStore.shared

    var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                MainTabView(authViewModel: authViewModel)
            } else {
                LoginView(authViewModel: authViewModel)
            }
        }
        .id(themeStore.selectedThemeID) // login/main รีสีตามธีม
        .tint(themeStore.palette.accent)
        .animation(.easeInOut, value: authViewModel.isAuthenticated)
        .onChange(of: themeStore.selectedThemeID) { _, _ in
            AppTabBarAppearance.apply(
                accent: themeStore.palette.accent,
                inactive: themeStore.palette.tabInactive
            )
        }
    }
}
