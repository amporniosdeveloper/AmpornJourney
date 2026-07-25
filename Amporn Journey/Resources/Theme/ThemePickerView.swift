//
//  ThemePickerView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

struct ThemePickerView: View {
    @Bindable var viewModel: SettingsViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.section) {
            Text("Choose Your Theme")
                .font(AppTheme.Typography.title)
                .foregroundStyle(AppTheme.Colors.textPrimary)
                .frame(maxWidth: .infinity)

            VStack(spacing: 10) {
                ForEach(AppThemeID.allCases) { id in
                    ThemeOptionCard(
                        id: id,
                        isSelected: viewModel.selectedThemeID == id
                    ) {
                        viewModel.selectTheme(id)
                        AppTabBarAppearance.apply()
                    }
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Color Palette")
                    .font(AppTheme.Typography.link)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                ThemePaletteSwatches(colors: viewModel.currentPalette.swatches)
            }

            Button("Cancel") { dismiss() }
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.Colors.accent)
                .frame(maxWidth: .infinity)
                .frame(height: AppTheme.Spacing.buttonHeight)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.Radius.button)
                        .stroke(AppTheme.Colors.accent, lineWidth: 1)
                )
        }
        .padding(AppTheme.Spacing.screenHorizontal)
        .padding(.vertical, 20)
        .background(AppTheme.Colors.background)
    }
}
