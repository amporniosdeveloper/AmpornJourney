//
//  ProfileInfoRow.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//

import SwiftUI

struct ProfileInfoRow: View {
    let title: String
    let value: String
    var showsDivider: Bool = true

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(title)
                    .font(AppTheme.Typography.button)
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                Spacer()
                Text(value)
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                    .multilineTextAlignment(.trailing)
            }
            .padding(.vertical, 12)

            if showsDivider {
                Divider()
            }
        }
    }
}
