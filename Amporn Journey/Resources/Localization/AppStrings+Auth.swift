//
//  Untitled.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 2/8/2569 BE.
//import Foundation

private enum AuthLanguage {
    static let pairs: [AppStrings.Key: (thai: String, english: String)] = [
        .authEmail: ("อีเมล", "Email"),
        .authPassword: ("รหัสผ่าน", "Password"),
        .authName: ("ชื่อ", "Name"),
        .authConfirmPassword: ("ยืนยันรหัสผ่าน", "Confirm Password"),
        .authOr: ("หรือ", "or"),
        .authContinueGoogle: ("ดำเนินการต่อด้วย Google", "Continue with Google"),
        .authLogin: ("เข้าสู่ระบบ", "Login"),
        .authSignUp: ("สมัครสมาชิก", "Sign Up"),
        .authCancel: ("ยกเลิก", "Cancel"),
        .authClose: ("ปิด", "Close"),

        .loginWelcomeTitle: ("🛫 ยินดีต้อนรับสู่ Travel 🌍", "🛫 Welcome to Travel 🌍"),
        .loginWelcomeSubtitle: ("เข้าสู่ระบบเพื่อเดินทางต่อ", "Login to continue your journey."),
        .loginForgotPassword: ("ลืมรหัสผ่าน?", "Forgot password?"),
        .loginNoAccount: ("ยังไม่มีบัญชี?", "Don't have an account?"),
        .loginSignUpLink: ("สมัครสมาชิก", "Sign up"),

        .signUpTitle: ("สร้างบัญชี", "Create Account"),
        .signUpSubtitle: ("เข้าร่วม Amporn Journey", "Join Amporn Journey"),
        .signUpHaveAccount: ("มีบัญชีอยู่แล้ว?", "Already have an account?"),
        .signUpLoginLink: ("เข้าสู่ระบบ", "Login"),
        .signUpAgreePrefix: ("ฉันยอมรับ", "I agree to the"),
        .signUpTermsLink: (
            "ข้อกำหนดและนโยบายความเป็นส่วนตัว",
            "Terms Conditions and Privacy Policy"
        ),

        .forgotTitle: ("ลืมรหัสผ่าน", "Forgot Password"),
        .forgotSubtitle: (
            "กรอกอีเมล แล้วเราจะส่งลิงก์สำหรับรีเซ็ตรหัสผ่านให้คุณ",
            "Enter your email and we'll send you a link to reset your password."
        ),
        .forgotSendLink: ("ส่งลิงก์รีเซ็ต", "Send Reset Link"),
        .forgotSuccess: (
            "ส่งลิงก์แล้ว! ตรวจสอบอีเมลของคุณ",
            "Reset link sent! Check your email."
        ),
        .forgotEnterEmail: ("กรุณากรอกอีเมล", "Please enter your email."),
        .forgotInvalidEmail: (
            "กรุณากรอกอีเมลให้ถูกต้อง",
            "Please enter a valid email address."
        ),

        .termsTitle: ("ข้อกำหนดและความเป็นส่วนตัว", "Terms & Privacy")
    ]
}

extension AppStrings {
    static func authString(_ key: Key, language: AppLanguage) -> String? {
        guard let pair = AuthLanguage.pairs[key] else { return nil }
        return language == .thai ? pair.thai : pair.english
    }
}
