//
//  AuthIdentity.swift
//  Amporn Journey
//
//  Result from Auth layer (Firebase later). Not a SwiftData model.
//
import Foundation

struct AuthIdentity: Equatable {
    let uid: String
    let email: String
    let displayName: String?  // Optional display name from Sign Up / Google / Apple

    init(uid: String, email: String, displayName: String? = nil) {
        self.uid = uid
        self.email = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        self.displayName = displayName?.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
