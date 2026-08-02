//
//  ProfileCardView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

struct ProfileCardView: View {
    let name: String
    let bio: String
    let email: String
    let memberSince: Date
    let dateOfBirth: Date
    let avatarData: Data?
    var onEditTap: () -> Void
    @State private var themeStore = ThemeStore.shared

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Image(systemName: "camera.macro")
                    .foregroundStyle(AppTheme.Colors.accent.opacity(0.7))
                Spacer()
                Button(action: onEditTap) {
                    Image(systemName: "gearshape")
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(themeStore.text(.profileEditA11y))
            }
            ProfileAvatarView(data: avatarData, size: 120)
            Text(name)
                .font(.system(size: 28, weight: .bold, design: .serif))
                .foregroundStyle(AppTheme.Colors.textPrimary)
            Text(bio)
                .font(AppTheme.Typography.subtitle)
                .foregroundStyle(AppTheme.Colors.textSecondary)
                .multilineTextAlignment(.center)
            VStack(spacing: 0) {
                ProfileInfoRow(title: themeStore.text(.profileEmail), value: email)
                ProfileInfoRow(
                    title: themeStore.text(.profileMemberSince),
                    value: AppDateFormat.monthYear(memberSince)
                )
                ProfileInfoRow(
                    title: themeStore.text(.profileDateOfBirth),
                    value: AppDateFormat.dayMonthYear(dateOfBirth),
                    showsDivider: false
                )
            }
            .padding(.horizontal, 14)
            .background(AppTheme.Colors.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .padding(20)
        .background(AppTheme.Colors.background)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 2)
    }
}
