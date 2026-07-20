//
//  ForgotPasswordView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//

import SwiftUI

struct ForgotPasswordView: View {
    @Environment(\.dismiss) private var dismiss  // ปิด sheet/modal

    @State private var email = ""                // state ภายใน modal เอง (ไม่ปนกับ login form)
    @State private var errorMessage: String?
    @State private var didSendLink = false         // แสดง success state

    var body: some View {
        VStack(spacing: AppTheme.Spacing.section) {

            // Header: title + ปุ่ม X
            HStack {
                Spacer()
                Text("Forgot Password")
                    .font(AppTheme.Typography.title)
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                Spacer()
            }
            .overlay(alignment: .trailing) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                        .frame(width: 32, height: 32)
                }
            }
            .padding(.top, 8)

            // พื้นที่ illustration (ทีหลังใส่รูปจาก Assets)
            RoundedRectangle(cornerRadius: 16)
                .fill(AppTheme.Colors.fieldBackground)
                .frame(height: 160)
                .overlay {
                    Image(systemName: "envelope.badge")
                        .font(.system(size: 48))
                        .foregroundStyle(AppTheme.Colors.accent.opacity(0.6))
                }

            if let errorMessage {
                Text(errorMessage)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            }

            if didSendLink {
                Text("Reset link sent! Check your email.")
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.accent)
                    .multilineTextAlignment(.center)
            } else {
                AuthTextField(
                    placeholder: "Email",
                    text: $email,
                    keyboardType: .emailAddress
                )

                PrimaryButton(title: "Send Reset Link") {
                    sendResetLink()
                }
            }

            Button("Cancel") {
                dismiss()
            }
            .font(AppTheme.Typography.link)
            .foregroundStyle(AppTheme.Colors.accent)

            Spacer()
        }
        .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        .background(AppTheme.Colors.background)
    }

    private func sendResetLink() {
        // validation แบบเดียวกับ ViewModel — MVP ใช้ mock
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)

        guard !email.isEmpty else {
            errorMessage = "Please enter your email."
            return
        }
        guard predicate.evaluate(with: email) else {
            errorMessage = "Please enter a valid email address."
            return
        }

        errorMessage = nil
        didSendLink = true  // MVP: mock success
    }
}
