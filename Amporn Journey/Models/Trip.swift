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
    var title: String
    var country: String
    var date: Date
    var notes: String
    var memories: String
    var isFavorite: Bool
    var photoData: [Data]
    var latitude: Double
    var longitude: Double
    var user: User?
    
    @Relationship(deleteRule: .nullify, inverse: \DiaryEntry.trip)
    var diaryEntries: [DiaryEntry] = []
    
    init(
        title: String,
        country: String,
        date: Date,
        notes: String = "",
        memories: String = "",
        isFavorite: Bool = false,
        photoData: [Data] = [],
        latitude: Double,
        longitude: Double
    ){
        self.title = title
        self.country = country
        self.date = date
        self.notes = notes
        self.memories = memories
        self.isFavorite = isFavorite
        self.photoData = photoData
        self.latitude = latitude
        self.longitude = longitude
    }
}
