//
//  SettingsView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//

import SwiftUI

struct SettingsView: View {
    @Bindable var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: AppTheme.Spacing.section) {
                Text("Setting")
                    .font(AppTheme.Typography.title)

                Text("Task 5.3 will add Language + Theme here.")
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                    .multilineTextAlignment(.center)

                // ชั่วคราวเพื่อเทสต์กลับ Auth — Epic 5 จะย้ายไปเมนูจริง
                Button("Log Out") {
                    authViewModel.logout()
                }
                .font(AppTheme.Typography.button)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: AppTheme.Spacing.buttonHeight)
                .background(AppTheme.Colors.accent)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle("Setting")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SettingsView(authViewModel: AuthViewModel())
}

