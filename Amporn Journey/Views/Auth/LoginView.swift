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
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                ScrollView {
                    VStack(alignment: .center, spacing: AppTheme.Spacing.section) {
                        // MARK: - Header
                        VStack(alignment: .center, spacing: 8) {
                            Text("🛫 Welcome to Travel 🌍")
                                .font(AppTheme.Typography.title)
                                .foregroundStyle(AppTheme.Colors.textPrimary)
                            Text("Login to continue your journey.")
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
                            SocialLoginButton(provider: .google) {
                                Task {
                                    await authViewModel.loginWithGoogle(context: modelContext)
                                }
                            }
                            SocialLoginButton(provider: .apple) {
                                authViewModel.loginWithApple(context: modelContext)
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
                    .background(
                        GeometryReader { contentGeo in
                            Color.clear
                                .onAppear {
                                    // #region agent log
                                    agentDebugLog(
                                        hypothesisId: "H1-H3",
                                        location: "LoginView.swift:layout",
                                        message: "Login layout metrics",
                                        data: [
                                            "viewportHeight": geo.size.height,
                                            "viewportWidth": geo.size.width,
                                            "safeTop": geo.safeAreaInsets.top,
                                            "safeBottom": geo.safeAreaInsets.bottom,
                                            "contentHeight": contentGeo.size.height,
                                            "topPadding": 40,
                                            "usesScrollView": true,
                                            "hasVerticalSpacer": false,
                                            "contentShorterThanViewport": contentGeo.size.height < geo.size.height,
                                            "slack": geo.size.height - contentGeo.size.height
                                        ]
                                    )
                                    // #endregion
                                }
                        }
                    )
                }
            }
            .background(AppTheme.Colors.background.ignoresSafeArea())
            // ซ่อน navigation bar ให้ clean ตาม design
            .navigationBarHidden(true)
            // Sheet: Forgot Password popup ตาม docs/design/01-auth-login.png
            .sheet(isPresented: $showForgotPassword) {
                ForgotPasswordView()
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
    
    // #region agent log
    private func agentDebugLog(
        hypothesisId: String,
        location: String,
        message: String,
        data: [String: Any]
    ) {
        let payload: [String: Any] = [
            "sessionId": "4eb246",
            "runId": "pre-fix",
            "hypothesisId": hypothesisId,
            "location": location,
            "message": message,
            "timestamp": Int(Date().timeIntervalSince1970 * 1000),
            "data": data
        ]
        guard let json = try? JSONSerialization.data(withJSONObject: payload) else { return }
        var request = URLRequest(url: URL(string: "http://127.0.0.1:7436/ingest/233c1c88-35ed-48db-b2c9-49ded78fb8aa")!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("4eb246", forHTTPHeaderField: "X-Debug-Session-Id")
        request.httpBody = json
        URLSession.shared.dataTask(with: request).resume()
    }
    // #endregion
}

#Preview {
    LoginView(authViewModel: AuthViewModel())
}
