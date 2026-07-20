//
//  LoginView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI

struct LoginView: View {

    // @Bindable รับ ViewModel จาก RootView (ไม่สร้างใหม่!)
    @Bindable var authViewModel: AuthViewModel

    // @State สำหรับ UI-only state (ไม่ใช่ business logic)
    @State private var showForgotPassword = false
    @State private var showSignUp = false

    // ชื่อผู้ใช้สำหรับ "Welcome [Name]" — MVP ใช้ค่าคงที่, ทีหลังดึงจาก UserDefaults/SwiftData
    private let welcomeName = "Amporn"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.section) {

                    // MARK: - Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome \(welcomeName)")
                            .font(AppTheme.Typography.title)
                            .foregroundStyle(AppTheme.Colors.textPrimary)

                        Text("Login to continue your journey.")
                            .font(AppTheme.Typography.subtitle)
                            .foregroundStyle(AppTheme.Colors.textSecondary)
                    }
                    .padding(.top, 40)

                    // MARK: - Error Message
                    if let error = authViewModel.errorMessage {
                        Text(error)
                            .font(.footnote)
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }

                    // MARK: - Social Login
                    VStack(spacing: AppTheme.Spacing.field) {
                        SocialLoginButton(provider: .google) {
                            // MVP: mock — ทีหลังต่อ Sign in with Google SDK
                            authViewModel.loginWithGoogle()
                        }

                        SocialLoginButton(provider: .apple) {
                            authViewModel.loginWithApple()
                        }
                    }

                    // MARK: - Divider
                    DividerWithText(text: "or")

                    // MARK: - Email / Password
                    VStack(spacing: AppTheme.Spacing.field) {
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
                    }

                    // MARK: - Forgot Password (ชิดขวา)
                    HStack {
                        Spacer()
                        Button("Forgot password?") {
                            showForgotPassword = true
                        }
                        .font(AppTheme.Typography.link)
                        .foregroundStyle(AppTheme.Colors.accent)
                    }

                    // MARK: - Login Button
                    PrimaryButton(
                        title: "Login",
                        action: { authViewModel.login() },
                        isEnabled: authViewModel.canSubmitLogin
                    )
                    .padding(.top, 8)

                    // MARK: - Footer → Sign Up
                    HStack(spacing: 4) {
                        Spacer()
                        Text("Don't have an account?")
                            .font(AppTheme.Typography.link)
                            .foregroundStyle(AppTheme.Colors.textSecondary)

                        Button("Sign up") {
                            showSignUp = true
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
            // ซ่อน navigation bar ให้ clean ตาม design
            .navigationBarHidden(true)

            // Sheet: Forgot Password Modal
            .sheet(isPresented: $showForgotPassword) {
                ForgotPasswordView()
                    .presentationDetents([.medium])       // modal สูงประมาณครึ่งจอ
                    .presentationDragIndicator(.visible)  // แถบลากปิด
            }

            // Navigation: ไป Sign Up
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView(authViewModel: authViewModel)
            }
        }
    }
}

#Preview {
    LoginView(authViewModel: AuthViewModel())
}
