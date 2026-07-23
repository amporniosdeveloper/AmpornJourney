//
//  Trip.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import Foundation
import SwiftData

@Model
final class Trip {
    var id: UUID
    var title: String
    var country: String
    var date: Date
    var notes: String
    var memories: String
    var isFavorite: Bool
    var locationName: String

    /// รูป — SwiftData จัดการ storage; ทีหลังค่อยใส่ @Attribute(.externalStorage) ทีละใบถ้าไฟล์ใหญ่
    var photoData: [Data]

    var latitude: Double
    var longitude: Double
    var user: User?

    @Relationship(deleteRule: .cascade, inverse: \DiaryEntry.trip)
    var diaryEntries: [DiaryEntry]?

    init(
        id: UUID = UUID(),
        title: String,
        country: String,
        date: Date,
        notes: String = "",
        memories: String = "",
        isFavorite: Bool = false,
        locationName: String = "",
        photoData: [Data] = [],
        latitude: Double,
        longitude: Double,
        diaryEntries: [DiaryEntry] = []
    ) {
        self.id = id
        self.title = title
        self.country = country
        self.date = date
        self.notes = notes
        self.memories = memories
        self.isFavorite = isFavorite
        self.locationName = locationName
        self.photoData = photoData
        self.latitude = latitude
        self.longitude = longitude
        self.diaryEntries = diaryEntries
    }
}
