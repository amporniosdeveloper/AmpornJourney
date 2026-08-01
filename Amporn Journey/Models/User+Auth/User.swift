//
//  User.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import Foundation
import SwiftData

@Model
final class User {
    var name: String
    var dateOfBirth: Date
    var memberSince: Date
    var bio: String
    var avatarData: Data?
    
    @Attribute(.unique) var authUID: String?  // Primary link to Firebase Auth uid (stable). Prefer this over email.
    @Attribute(.unique) var email: String      // ผลลัพธ์จริง: @Attribute(.unique) จะ apply ให้ แค่ email
    @Relationship(deleteRule: .cascade, inverse: \Trip.user)
    var trips: [Trip]?
    
    static let incompleteDateOfBirth: Date = .distantPast
    
    init(
           authUID: String? = nil,
           name: String,
           email: String,
           dateOfBirth: Date = User.incompleteDateOfBirth,
           memberSince: Date = .now,
           bio: String = "",
           avatarData: Data? = nil
       ) {
           self.authUID = authUID
           self.name = name
           self.email = email.lowercased()
           self.dateOfBirth = dateOfBirth
           self.memberSince = memberSince
           self.bio = bio
           self.avatarData = avatarData
           self.trips = []
       }
    
    /// required = name + real DOB; optional = bio, avatar
      var isProfileComplete: Bool {
          let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
          let hasName = !trimmedName.isEmpty
          let hasRealDOB = dateOfBirth > User.incompleteDateOfBirth
          return hasName && hasRealDOB
      }
}
