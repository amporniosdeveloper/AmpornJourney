//
//  ForgotPasswordView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//
import SwiftUI

struct ForgotPasswordView: View {
    @Bindable var authViewModel: AuthViewModel  // หรือ let ถ้าไม่ bind property ของ VM
    @Environment(\.dismiss) private var dismiss
    @State private var email = ""
    @State private var errorMessage: String?
    @State private var didSendLink = false
    @State private var isLoading = false
    var body: some View {
        VStack(spacing: 20) {
            header
            
            Image(systemName: "envelope")
                .font(.system(size: 56, weight: .light))
                .foregroundStyle(AppTheme.Colors.textPrimary)
                .padding(.top, 4)
            
            Text("Enter your email and we'll send you a link to reset your password.")
                .font(AppTheme.Typography.subtitle)
                .foregroundStyle(AppTheme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 4)
            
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
            .padding(.top, 4)
        }
        .padding(.horizontal, 24)
        .padding(.top, 20)
        .padding(.bottom, 28)
        .frame(maxWidth: .infinity)
        .background(AppTheme.Colors.fieldBackground)
    }
    
    private var header: some View {
        ZStack(alignment: .topTrailing) {
            Text("Forgot Password")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.Colors.textPrimary)
                .frame(maxWidth: .infinity)
            
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                    .frame(width: 28, height: 28)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Close")
        }
    }
    
    private func sendResetLink() {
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
        isLoading = true

        Task {
            defer { isLoading = false }
            do {
                try await authViewModel.requestPasswordReset(email: email)
                didSendLink = true
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}

#Preview {
    ForgotPasswordView(authViewModel: AuthViewModel())
}
