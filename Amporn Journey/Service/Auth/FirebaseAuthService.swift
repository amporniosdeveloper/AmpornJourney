//
//  FirebaseAuthService.swift
//  Amporn Journey
//
import Foundation
import FirebaseAuth
import FirebaseCore
import GoogleSignIn
import UIKit

enum FirebaseAuthServiceError: LocalizedError {
    case underlying(String)

    var errorDescription: String? {
        switch self {
        case .underlying(let message):
            return message
        }
    }
}

struct FirebaseAuthService {
    func signIn(email: String, password: String) async throws -> AuthIdentity {
        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            return makeIdentity(from: result.user, displayName: result.user.displayName)
        } catch {
            throw FirebaseAuthServiceError.underlying(friendlyMessage(for: error))
        }
    }
    
    func signInWithGoogle(presenting viewController: UIViewController) async throws -> AuthIdentity {
        do {
            guard let clientID = FirebaseApp.app()?.options.clientID else {
                throw FirebaseAuthServiceError.underlying("Missing Firebase client ID.")
            }
            let config = GIDConfiguration(clientID: clientID)
            GIDSignIn.sharedInstance.configuration = config
            let result = try await GIDSignIn.sharedInstance.signIn(withPresenting: viewController)
            guard let idToken = result.user.idToken?.tokenString else {
                throw FirebaseAuthServiceError.underlying("Missing Google ID token.")
            }
            let accessToken = result.user.accessToken.tokenString
            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: accessToken
            )
            let authResult = try await Auth.auth().signIn(with: credential)
            let profileName = result.user.profile?.name
            return makeIdentity(
                from: authResult.user,
                displayName: profileName ?? authResult.user.displayName
            )
        } catch {
            throw FirebaseAuthServiceError.underlying(friendlyMessage(for: error))
        }
    }

    func createUser(email: String, password: String, displayName: String) async throws -> AuthIdentity {
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            let change = result.user.createProfileChangeRequest()
            change.displayName = displayName
            try await change.commitChanges()
            return makeIdentity(from: result.user, displayName: displayName)
        } catch {
            throw FirebaseAuthServiceError.underlying(friendlyMessage(for: error))
        }
    }

    func signOut() throws {
        try Auth.auth().signOut()
        GIDSignIn.sharedInstance.signOut()
    }

    private func makeIdentity(from user: FirebaseAuth.User, displayName: String?) -> AuthIdentity {
        AuthIdentity(
            uid: user.uid,
            email: user.email ?? "",
            displayName: displayName
        )
    }

    private func friendlyMessage(for error: Error) -> String {
        let nsError = error as NSError
        guard let code = AuthErrorCode(rawValue: nsError.code) else {
            return error.localizedDescription
        }
        switch code {
        case .wrongPassword, .invalidCredential, .userNotFound:
            return "Invalid email or password."
        case .emailAlreadyInUse:
            return "This email is already registered."
        case .weakPassword:
            return "Password must be at least 6 characters."
        case .invalidEmail:
            return "Please enter a valid email address."
        case .networkError:
            return "Network error. Please try again."
        default:
            return error.localizedDescription
        }
    }
    
    func sendPasswordReset(email: String) async throws {
        do {
            try await Auth.auth().sendPasswordReset(withEmail: email)
        } catch {
            throw FirebaseAuthServiceError.underlying(friendlyMessage(for: error))
        }
    }
}
