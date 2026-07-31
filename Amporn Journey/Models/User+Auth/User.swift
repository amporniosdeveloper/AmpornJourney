//
//  User.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import Foundation
import SwiftData
import CryptoKit // เพิ่มเข้ามาเพราะเราจะ hash password ด้วย SHA256 ที่มากับ Apple framework นี้เลย ไม่ต้องพึ่ง library ข้างนอก

@Model
final class User {
    var name: String
    var passwordHash: String?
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
           passwordHash: String? = nil,
           dateOfBirth: Date = User.incompleteDateOfBirth,
           memberSince: Date = .now,
           bio: String = "",
           avatarData: Data? = nil
       ) {
           self.authUID = authUID
           self.name = name
           self.email = email.lowercased()
           self.passwordHash = passwordHash.map(User.hash)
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
    
    static func hash(_ password: String) -> String {
        let inputData = Data(password.utf8)
        let digest = SHA256.hash(data: inputData)
        return digest.compactMap { String(format: "%02x", $0) }.joined()
    }
}
