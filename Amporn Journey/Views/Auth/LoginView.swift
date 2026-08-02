//
//  LoginView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
import SwiftData

struct LoginView: View {
    // @Bindable รับ ViewModel จาก RootView (ไม่สร้างใหม่!)
    @Bindable var authViewModel: AuthViewModel
    // @State สำหรับ UI-only state (ไม่ใช่ business logic)
    @State private var showForgotPassword = false
    @State private var showSignUp = false
    @State private var themeStore = ThemeStore.shared
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                ScrollView {
                    VStack(alignment: .center, spacing: AppTheme.Spacing.section) {
                        // MARK: - Header
                        VStack(alignment: .center, spacing: 8) {
                            Text(themeStore.text(.loginWelcomeTitle))
                                .font(AppTheme.Typography.title)
                                .foregroundStyle(AppTheme.Colors.textPrimary)
                            Text(themeStore.text(.loginWelcomeSubtitle))
                                .font(AppTheme.Typography.subtitle)
                                .foregroundStyle(AppTheme.Colors.textSecondary)
                        }
                        .padding(.top, 40)
                        Spacer()
                        // MARK: - Error Message
                        if let error = authViewModel.errorMessage {
                            Text(error)
                                .font(.footnote)
                                .foregroundStyle(.red)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        // MARK: - Social Login
                        VStack(alignment: .center, spacing: AppTheme.Spacing.field) {
                            SocialLoginButton(
                                title: themeStore.text(.authContinueGoogle),
                                iconName: "g.circle.fill"
                            ) {
                                Task { await authViewModel.loginWithGoogle(context: modelContext) }
                            }
                        }
                        // MARK: - Divider
                        DividerWithText(text: themeStore.text(.authOr))
                        // MARK: - Email / Password
                        VStack(spacing: AppTheme.Spacing.field) {
                            AuthTextField(
                                placeholder: themeStore.text(.authEmail),
                                text: $authViewModel.email,
                                keyboardType: .emailAddress
                            )
                            AuthTextField(
                                placeholder: themeStore.text(.authPassword),
                                text: $authViewModel.password,
                                isSecure: true
                            )
                        }
                        // MARK: - Forgot Password (ชิดขวา)
                        HStack {
                            Spacer()
                            Button(
                                themeStore.text(.loginForgotPassword)
                            ) {
                                showForgotPassword = true
                            }
                            .font(AppTheme.Typography.link)
                            .foregroundStyle(AppTheme.Colors.accent)
                        }
                        // MARK: - Login Button
                        PrimaryButton(
                            title: themeStore.text(.authLogin),
                            action: {
                                Task {
                                    await authViewModel.loginWithEmail(context: modelContext)
                                }
                            },
                            isEnabled: authViewModel.canSubmitLogin
                        )
            .padding(.top, 8)
                        // MARK: - Footer → Sign Up
                        HStack(spacing: 4) {
                            Spacer()
                            Text(themeStore.text(.loginNoAccount))
                                .font(AppTheme.Typography.link)
                                .foregroundStyle(AppTheme.Colors.textSecondary)
                            Button(
                                themeStore.text(.loginSignUpLink)) {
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
            }
            .background(AppTheme.Colors.background.ignoresSafeArea())
            // ซ่อน navigation bar ให้ clean ตาม design
            .navigationBarHidden(true)
            // Sheet: Forgot Password popup ตาม docs/design/01-auth-login.png
            .sheet(isPresented: $showForgotPassword) {
                ForgotPasswordView(authViewModel: authViewModel)
                    .presentationDetents([.height(420)])
                    .presentationDragIndicator(.hidden)
                    .presentationCornerRadius(20)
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
