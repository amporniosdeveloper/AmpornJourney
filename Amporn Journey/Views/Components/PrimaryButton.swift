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
                .frame(maxWidth: .infinity)           // เต็มความกว้าง
                .frame(height: AppTheme.Spacing.buttonHeight)
                .background(
                    isEnabled
                        ? AppTheme.Colors.accent
                        : AppTheme.Colors.accent.opacity(0.4)  // disabled = จางลง
                )
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
        }
        .disabled(!isEnabled)  // ปิดการกดเมื่อ disabled
    }
}
