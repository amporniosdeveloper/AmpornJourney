//
//  SignUpView..swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
import SwiftData

struct SignUpView: View {
    // ViewModel ตัวเดียวกับ Login / Root — Single Source of Truth
    @Bindable var authViewModel: AuthViewModel
    // ปิดหน้านี้แล้วกลับ Login (อยู่ใน NavigationStack ของ Login)
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var showTermsPrivacy = false
    @State private var themeStore = ThemeStore.shared
    
    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: AppTheme.Spacing.section) {
                
                // MARK: - Header (ตรง UI: Create Account + Join Amporn Journey)
                VStack(spacing: 8) {
                    Text(themeStore.text(.signUpTitle))
                        .font(AppTheme.Typography.title)
                        .foregroundStyle(AppTheme.Colors.textPrimary)
                    Text(themeStore.text(.signUpSubtitle))
                        .font(AppTheme.Typography.subtitle)
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                }
                .padding(.top, 40)
                // MARK: - Error
                if let error = authViewModel.errorMessage {
                    Text(error)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                // MARK: - Fields (Name → Email → Password → Confirm)
                VStack(spacing: AppTheme.Spacing.field) {
                    AuthTextField(
                        placeholder: "Name",
                        text: $authViewModel.name
                    )
                    AuthTextField(
                        placeholder: "Email",
                        text: $authViewModel.email,
                        keyboardType: .emailAddress
                    )
                    AuthTextField(
                        placeholder: "Password",
                        text: $authViewModel.password,
                        isSecure: true
                    )
                    AuthTextField(
                        placeholder: "Confirm Password",
                        text: $authViewModel.confirmPassword,
                        isSecure: true
                    )
                }
                // MARK: - Terms checkbox
                TermsCheckbox(
                    isAgreed: $authViewModel.agreedToTerms,
                    agreePrefix: themeStore.text(.signUpAgreePrefix),
                    termsLinkTitle: themeStore.text(.signUpTermsLink),
                    onTermsTapped: { showTermsPrivacy = true }
                )
                .frame(maxWidth: .infinity, alignment: .leading)
                // MARK: - Sign Up button
                PrimaryButton(
                    title: themeStore.text(.authSignUp),
                    action: {
                        Task {
                            await authViewModel.signUp(context: modelContext)
                        }
                    },
                    isEnabled: authViewModel.canSubmitSignUp
                )
                .padding(.top, 8)
                // MARK: - Footer → กลับ Login
                HStack(spacing: 4) {
                    Spacer()
                    Text(themeStore.text(.signUpHaveAccount))
                        .font(AppTheme.Typography.link)
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                    Button(themeStore.text(.signUpLoginLink)) {
                        // เคลียร์ error ก่อนกลับ ไม่ให้ข้อความค้างบน Login
                        authViewModel.errorMessage = nil
                        dismiss()
                    }
                    .font(AppTheme.Typography.link)
                    .foregroundStyle(AppTheme.Colors.accent)
                    Spacer()
                }
                .padding(.top, 8)
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.bottom, 32)
        }
        .background(AppTheme.Colors.background.ignoresSafeArea())
        .navigationBarHidden(true)
        // เคลียร์ error ตอนเข้าหน้า — ไม่ให้ error จาก Login ค้างมา
        .onAppear {
            authViewModel.errorMessage = nil
        }
        .sheet(isPresented: $showTermsPrivacy) {
            TermsPrivacyView()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    NavigationStack {
        SignUpView(authViewModel: AuthViewModel())
    }
}
