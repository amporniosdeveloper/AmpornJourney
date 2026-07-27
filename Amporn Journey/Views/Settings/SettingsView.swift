//
//  SettingsView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI

struct SettingsView: View {
    @Bindable var authViewModel: AuthViewModel
    @State private var viewModel = SettingsViewModel()
    @State private var themeStore = ThemeStore.shared
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: AppTheme.Spacing.section) {
                    SettingsSectionCard(title: "ABOUT APP") {
                        SettingsRow(
                            systemImage: "globe",
                            title: "Language",
                            value: viewModel.languageLabel
                        ) {
                            viewModel.cycleLanguage()
                        }
                        Divider().padding(.leading, 50)
                        SettingsRow(
                            systemImage: "paintpalette",
                            title: "Theme",
                            value: viewModel.themeLabel
                        ) {
                            viewModel.showThemePicker = true
                        }
                    }
                    SettingsSectionCard(title: "APP INFO") {
                        SettingsRow(
                            systemImage: "info.circle",
                            title: "Version App",
                            value: viewModel.appVersion,
                            showsChevron: false
                        ) {}
                    }
                    SettingsSectionCard(title: "ACCOUNT") {
                        SettingsRow(
                            systemImage: "rectangle.portrait.and.arrow.right",
                            title: "Logout",
                            showsChevron: false,
                            isDestructive: true
                        ) {
                            authViewModel.logout()
                        }
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                .padding(.vertical, 20)
            }
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle("Setting")
            .navigationBarTitleDisplayMode(.inline)
            
            .sheet(isPresented: $viewModel.showThemePicker) {
                ThemePickerView(viewModel: viewModel)
                    .presentationDetents([.medium, .large])
            }
            .onChange(of: themeStore.selectedThemeID) { _, _ in
                AppTabBarAppearance.apply(
                    accent: themeStore.palette.accent,
                    inactive: themeStore.palette.tabInactive
                )
            }
        }
    }
}

#Preview {
    SettingsView(authViewModel: AuthViewModel())
}
