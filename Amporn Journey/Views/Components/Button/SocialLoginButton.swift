//
//  SocialLoginButton.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//
import SwiftUI

enum SocialProvider {
    case google
    case apple

    var title: String {
        switch self {
        case .google: return "Continue with Google"
        case .apple:  return "Continue with Apple"
        }
    }

    var iconName: String {
        switch self {
        case .google: return "g.circle.fill"   // SF Symbol ชั่วคราว (ทีหลังใส่ asset จริง)
        case .apple:  return "apple.logo"
        }
    }
}

struct SocialLoginButton: View {
    let provider: SocialProvider
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: provider.iconName)
                    .font(.system(size: 20))
                    .foregroundStyle(AppTheme.Colors.textPrimary)

                Text(provider.title)
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(AppTheme.Colors.textPrimary)

                Spacer()  // ดัน content ไปซ้าย
            }
            .padding(.horizontal, 16)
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
