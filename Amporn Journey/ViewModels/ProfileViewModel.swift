//
//  ProfileViewModel.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//

import Foundation
import Observation
import SwiftData

@Observable
final class ProfileViewModel {
    // MARK: - Display (จาก disk)
    var name: String = ""
    var email: String = ""
    var bio: String = ""
    var memberSince: Date = .now
    var dateOfBirth: Date = .now
    var avatarData: Data?

    // MARK: - Edit draft
    var draftName: String = ""
    var draftEmail: String = ""
    var draftBio: String = ""
    var draftDateOfBirth: Date = .now
    var draftAvatarData: Data?

    var errorMessage: String?
    private var userID: PersistentIdentifier?

    var canSave: Bool {
        !draftName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && isValidEmail(draftEmail)
    }

    func load(using repository: UserRepository) {
        errorMessage = nil
        do {
            let user = try repository.fetchOrCreateDefault()
            apply(from: user)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func beginEditing() {
        draftName = name
        draftEmail = email
        draftBio = bio
        draftDateOfBirth = dateOfBirth
        draftAvatarData = avatarData
        errorMessage = nil
    }

    func save(using repository: UserRepository) {
        errorMessage = nil
        guard canSave else {
            errorMessage = "Please enter a valid name and email."
            return
        }
        do {
            let user = try repository.fetchOrCreateDefault()
            user.name = draftName.trimmingCharacters(in: .whitespacesAndNewlines)
            user.email = draftEmail.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            user.bio = draftBio.trimmingCharacters(in: .whitespacesAndNewlines)
            user.dateOfBirth = draftDateOfBirth
            user.avatarData = draftAvatarData
            try repository.save()
            apply(from: user)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func apply(from user: User) {
        userID = user.persistentModelID
        name = user.name
        email = user.email
        bio = user.bio
        memberSince = user.memberSince
        dateOfBirth = user.dateOfBirth
        avatarData = user.avatarData
    }

    private func isValidEmail(_ email: String) -> Bool {
        let value = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let format = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", format).evaluate(with: value)
    }
}

