//
//  AuthViewModel.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import Foundation
import Observation

@Observable
final class AuthViewModel {
    var email = ""
    var password = ""
    var confirmPassword = ""
    var name = ""
    var agreedToTerms = false
    var errorMessage: String?
    var isAuthenticated = false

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

    // MARK: - Actions
    func login() {
        errorMessage = nil

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please fill in all fields."
            return
        }
        guard isEmailValid else {
            errorMessage = "Please enter a valid email address."
            return
        }

        isAuthenticated = true
    }

    func loginWithGoogle() {
        errorMessage = nil
        isAuthenticated = true
    }

    func loginWithApple() {
        errorMessage = nil
        isAuthenticated = true
    }

    func signUp() {
        errorMessage = nil
        guard !name.isEmpty,
              !email.isEmpty,
              !password.isEmpty,
              !confirmPassword.isEmpty else {
            errorMessage = "Please fill in all fields."
            return
        }
        guard isEmailValid else {
            errorMessage = "Please enter a valid email address."
            return
        }
        guard password.count >= 6 else {
            errorMessage = "Password must be at least 6 characters."
            return
        }
        guard password == confirmPassword else {
            errorMessage = "Passwords do not match."
            return
        }
        
        guard agreedToTerms else {
            errorMessage = "Please agree to the Terms and Privacy Policy."
            return
        }
        isAuthenticated = true
    }

    func logout() {
        isAuthenticated = false
        email = ""
        password = ""
        confirmPassword = ""
        name = ""
        errorMessage = nil
    }
}
