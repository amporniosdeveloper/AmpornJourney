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
    
    @Attribute(.unique) var email: String //  ผลลัพธ์จริง: @Attribute(.unique) จะ apply ให้ แค่ email
    var name: String
    var passwordHash: String
    var dateOfBirth: Date
    var memberSince: Date
    var bio: String
    var avatarData: Data?
    
    @Relationship(deleteRule: .cascade, inverse: \Trip.user)
    var trips: [Trip]?
    
    init(
        name: String,
        email: String,
        password: String,
        dateOfBirth: Date,
        memberSince: Date = .now,
        bio: String = "Let's travel the world",
        avatarData: Data? = nil
    ) {
        self.name = name
        self.email = email.lowercased()
        self.passwordHash = User.hash(password)
        self.dateOfBirth = dateOfBirth
        self.memberSince = memberSince
        self.bio = bio
        self.avatarData = avatarData
        self.trips = []
    }
    
    static func hash(_ password: String) -> String {
        let inputData = Data(password.utf8)
        let digest = SHA256.hash(data: inputData)
        return digest.compactMap { String(format: "%02x", $0) }.joined()
    }
    
    func verity(password: String) -> Bool {
        User.hash(password) == passwordHash
    }
}
