//
//  SocialLoginButton.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//
import SwiftUI

struct SocialLoginButton: View {
    let title: String
    let iconName: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: iconName)
                    .font(.system(size: 20))
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                Text(title)
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(AppTheme.Colors.textPrimary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: AppTheme.Spacing.buttonHeight)
            .background(AppTheme.Colors.fieldBackground)
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.button)
                    .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
        }
    }
}
