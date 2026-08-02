//
//  AuthViewModel.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import Foundation
import Observation
import SwiftData
import UIKit

@Observable
final class AuthViewModel {
    var email = ""
    var password = ""
    var confirmPassword = ""
    var name = ""
    var agreedToTerms = false
    var errorMessage: String?
    var isAuthenticated = false
    var currentUserID: String?
    var needsProfileCompletion = false
    private let authService = FirebaseAuthService()
    var isAuthLoading = false
    
    var canSubmitLogin: Bool {
        !email.isEmpty && !password.isEmpty
    }
    
    var canSubmitSignUp: Bool {
        !name.isEmpty
        && !email.isEmpty
        && !password.isEmpty
        && !confirmPassword.isEmpty
        && agreedToTerms
    }
    
    private var isEmailValid: Bool {
        let emailFormat = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailFormat)
        return emailPredicate.evaluate(with: email)
    }
    
    // MARK: - Session helpers
    func bindSession(userID: String, profileComplete: Bool) {
        currentUserID = userID
        isAuthenticated = true
        needsProfileCompletion = !profileComplete
    }
    
    func clearSession() {
        isAuthenticated = false
        currentUserID = nil
        needsProfileCompletion = false
    }
    
    // ① identity ready → ③ find/create → ④ bind → ⑤ Root routes Complete/MainTab
    func completeAuthPipeline(identity: AuthIdentity, context: ModelContext) {
        do {
            let repository = UserRepository(context: context)
            let user = try repository.findOrCreate(from: identity)
            let sessionID = user.authUID ?? user.email
            bindSession(userID: sessionID, profileComplete: user.isProfileComplete)
        } catch {
            errorMessage = ThemeStore.shared.text(.errorCouldNotStartSession)
            clearSession()
        }
    }
    
    @MainActor
    func loginWithGoogle(context: ModelContext) async {
        errorMessage = nil
        isAuthLoading = true
        defer { isAuthLoading = false }

        guard let rootVC = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .flatMap(\.windows)
            .first(where: \.isKeyWindow)?
            .rootViewController else {
            errorMessage = ThemeStore.shared.text(.errorGooglePresent)
            return
        }

        // หา top-most VC ถ้ามี sheet/nav
        var presenter = rootVC
        while let presented = presenter.presentedViewController {
            presenter = presented
        }

        do {
            let identity = try await authService.signInWithGoogle(presenting: presenter)
            completeAuthPipeline(identity: identity, context: context)
        } catch {
            errorMessage = error.localizedDescription
            clearSession()
        }
    }
  
    func loginWithEmail(context: ModelContext) async {
        errorMessage = nil
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = ThemeStore.shared.text(.errorFillAllFields)
            return
        }
        guard isEmailValid else {
            errorMessage = ThemeStore.shared.text(.errorInvalidEmail)
            return
        }
        
        isAuthLoading = true
        defer { isAuthLoading = false }
        
        do {
            let identity = try await authService.signIn(email: email, password: password)
            completeAuthPipeline(identity: identity, context: context)
        } catch {
            errorMessage = error.localizedDescription
            clearSession()
        }
    }
    
    @MainActor
    func signUp(context: ModelContext) async {
        errorMessage = nil
        guard !name.isEmpty,
              !email.isEmpty,
              !password.isEmpty,
              !confirmPassword.isEmpty else {
            errorMessage = ThemeStore.shared.text(.errorFillAllFields)
            return
        }
        guard isEmailValid else {
            errorMessage = ThemeStore.shared.text(.errorInvalidEmail)
            return
        }
        guard password.count >= 6 else {
            errorMessage = ThemeStore.shared.text(.errorPasswordTooShort)
            return
        }
        guard password == confirmPassword else {
            errorMessage = ThemeStore.shared.text(.errorPasswordsDoNotMatch)
            return
        }
        guard agreedToTerms else {
            errorMessage = ThemeStore.shared.text(.errorAgreeTerms)
            return
        }
        
        isAuthLoading = true
        defer { isAuthLoading = false }
        
        do {
              let identity = try await authService.createUser(
                  email: email,
                  password: password,
                  displayName: name
              )
              completeAuthPipeline(identity: identity, context: context)
          } catch {
              errorMessage = error.localizedDescription
              clearSession()
          }
    }
    
    func markProfileCompleted() {
        needsProfileCompletion = false
    }
    
    func logout() {
        try? authService.signOut()
        clearSession()
        email = ""
        password = ""
        confirmPassword = ""
        name = ""
        agreedToTerms = false
        errorMessage = nil
    }
    
    @MainActor
    func requestPasswordReset(email: String) async throws {
        let trimmed = email.trimmingCharacters(in: .whitespacesAndNewlines)
        try await authService.sendPasswordReset(email: trimmed)
    }
}
