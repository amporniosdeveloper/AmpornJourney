//
//  FormTextField.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import SwiftUI

struct FormTextField: View {
    let placeholder: String
    @Binding var text: String
    var trailingSystemImage: String? = nil

    var body: some View {
        HStack(spacing: 10) {
            TextField("", text: $text, prompt: prompt)
                .font(AppTheme.Typography.body)
                .foregroundStyle(AppTheme.Colors.textPrimary)
                .textInputAutocapitalization(.words)
                .autocorrectionDisabled(false)

            if let trailingSystemImage {
                Image(systemName: trailingSystemImage)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
            }
        }
        .padding(.horizontal, 16)
        .frame(height: AppTheme.Spacing.buttonHeight)
        .background(AppTheme.Colors.fieldBackground)
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
    }

    private var prompt: Text {
        Text(placeholder).foregroundStyle(AppTheme.Colors.placeholder)
    }
}
