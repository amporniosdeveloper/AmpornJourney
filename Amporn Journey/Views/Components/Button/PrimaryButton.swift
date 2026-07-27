//
//  PrimaryButton.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    var isEnabled: Bool = true

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTheme.Typography.button)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: AppTheme.Spacing.buttonHeight)
                .background(
                    isEnabled
                        ? AppTheme.Colors.accent
                        : AppTheme.Colors.accent.opacity(0.4)
                )
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
        }
        .disabled(!isEnabled)  // ปิดการกดเมื่อ disabled
    }
}
