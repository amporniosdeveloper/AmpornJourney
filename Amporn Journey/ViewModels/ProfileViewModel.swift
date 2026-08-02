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
    var name: String = ""
    var email: String = ""
    var bio: String = ""
    var memberSince: Date = .now
    var dateOfBirth: Date = .now
    var avatarData: Data?
    var draftName: String = ""
    var draftEmail: String = ""
    var draftBio: String = ""
    var draftDateOfBirth: Date = .now
    var draftAvatarData: Data?
    var errorMessage: String?
    private var userID: PersistentIdentifier?
    
    func canSave(mode: ProfileMode) -> Bool {
        let nameOK = !draftName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        let emailOK = isValidEmail(draftEmail)
        let dobOK = draftDateOfBirth > User.incompleteDateOfBirth
        switch mode {
        case .edit:
            return nameOK && emailOK
        case .complete:
            // Epic 9 rule: name + real DOB required
            return nameOK && emailOK && dobOK
        }
    }
    
    func load(sessionUserID: String?, using repository: UserRepository) {
        errorMessage = nil
        guard let sessionUserID, !sessionUserID.isEmpty else {
            errorMessage = ThemeStore.shared.text(.errorNoSignedInUser)
            return
        }
        do {
            guard let user = try repository.fetchBySessionID(sessionUserID) else {
                errorMessage = ThemeStore.shared.text(.errorUserNotFound)
                return
            }
            apply(from: user)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func beginEditing() {
        draftName = name
        draftEmail = email
        draftBio = bio
        draftDateOfBirth = dateOfBirth == User.incompleteDateOfBirth ? Date() : dateOfBirth
        draftAvatarData = avatarData
        errorMessage = nil
    }
    
    func save(sessionUserID: String?, mode: ProfileMode, using repository: UserRepository) {
        errorMessage = nil
        guard canSave(mode: mode) else {
            errorMessage = mode == .complete
                ? ThemeStore.shared.text(.errorCompleteProfileFields)
                : ThemeStore.shared.text(.errorEditProfileFields)
            return
        }
        guard let sessionUserID, !sessionUserID.isEmpty else {
            errorMessage = ThemeStore.shared.text(.errorNoSignedInUser)
            return
        }
        do {
            guard let user = try repository.fetchBySessionID(sessionUserID) else {
                errorMessage = ThemeStore.shared.text(.errorUserNotFound)
                return
            }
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
