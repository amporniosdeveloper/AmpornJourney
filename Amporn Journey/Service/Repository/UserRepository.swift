//
//  UserRepository.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import Foundation
import SwiftData

struct UserRepository {
    let context: ModelContext
    
    func fetchOrCreateDefault() throws -> User {
        let descriptor = FetchDescriptor<User>()
        if let existing = try context.fetch(descriptor).first {
            return existing
        }
        let user = User(
            authUID: nil,
            name: "Amporn",
            email: "amporn@email.com",
            passwordHash: "changeme",
            dateOfBirth: Calendar.current.date(
                from: DateComponents(year: 1987, month: 5, day: 12)
            ) ?? .now,
            memberSince: Calendar.current.date(
                from: DateComponents(year: 2025, month: 1, day: 1)
            ) ?? .now,
            bio: "Let's travel the world"
        )
        context.insert(user)
        try context.save()
        return user
    }
    
    func findOrCreate(from identity: AuthIdentity) throws -> User {
        let uid = identity.uid
        var descriptor = FetchDescriptor<User>(
            predicate: #Predicate { user in
                user.authUID == uid
            }
        )
        descriptor.fetchLimit = 1
        if let existing = try context.fetch(descriptor).first {
            return existing
        }
        let initialName = identity.displayName ?? ""
        let user = User(
            authUID: identity.uid,
            name: initialName,
            email: identity.email,
            passwordHash: nil,
            dateOfBirth: User.incompleteDateOfBirth,
            bio: ""
        )
        context.insert(user)
        try context.save()
        return user
    }
    
    func fetchBySessionID(_ sessionID: String) throws -> User? {
        let uid = sessionID
        var byAuthUID = FetchDescriptor<User>(
            predicate: #Predicate { user in
                user.authUID == uid
            }
        )
        
        byAuthUID.fetchLimit = 1
        if let matched = try context.fetch(byAuthUID).first {
            return matched
        }

        let email = sessionID.lowercased()
        var byEmail = FetchDescriptor<User>(
            predicate: #Predicate { user in
                user.email == email
            }
        )
        
        byEmail.fetchLimit = 1
        return try context.fetch(byEmail).first
    }
    
    func save() throws {
        try context.save()
    }
}
