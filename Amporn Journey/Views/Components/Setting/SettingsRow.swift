//
//  SettingsRow.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

struct SettingsRow: View {
    let systemImage: String
    let title: String
    var value: String? = nil
    var showsChevron: Bool = true
    var isDestructive: Bool = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .foregroundStyle(isDestructive ? Color.red : AppTheme.Colors.accent)
                    .frame(width: 24)

                Text(title)
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(isDestructive ? Color.red : AppTheme.Colors.textPrimary)

                Spacer()

                if let value {
                    Text(value)
                        .font(AppTheme.Typography.subtitle)
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                }

                if showsChevron {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
