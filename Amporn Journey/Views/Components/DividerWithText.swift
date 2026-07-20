//
//  DividerWithText.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//

import SwiftUI

struct DividerWithText: View {
    let text: String

    var body: some View {
        HStack(spacing: 16) {
            // เส้นซ้าย — ยืดเต็มพื้นที่ที่เหลือ
            Rectangle()
                .fill(AppTheme.Colors.fieldBorder)
                .frame(height: 1)

            Text(text)
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.textSecondary)

            Rectangle()
                .fill(AppTheme.Colors.fieldBorder)
                .frame(height: 1)
        }
    }
}
