//
//  SettingsSectionCard.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

struct SettingsSectionCard<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.textSecondary)
                .padding(.horizontal, 4)

            VStack(spacing: 0) {
                content
            }
            .background(AppTheme.Colors.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}
