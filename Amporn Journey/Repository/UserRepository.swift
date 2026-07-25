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

    /// มี user แล้วใช้คนแรก — ไม่มีให้สร้าง default (MVP local profile)
    func fetchOrCreateDefault() throws -> User {
        let descriptor = FetchDescriptor<User>()
        if let existing = try context.fetch(descriptor).first {
            return existing
        }

        let user = User(
            name: "Amporn",
            email: "amporn@email.com",
            password: "changeme",
            dateOfBirth: Calendar.current.date(from: DateComponents(year: 1987, month: 5, day: 12)) ?? .now,
            memberSince: Calendar.current.date(from: DateComponents(year: 2025, month: 1, day: 1)) ?? .now,
            bio: "Let's travel the world"
        )
        context.insert(user)
        try context.save()
        return user
    }

    func save() throws {
        try context.save()
    }
}
