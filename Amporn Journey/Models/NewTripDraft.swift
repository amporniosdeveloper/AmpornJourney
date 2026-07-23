//
//  NewTripDraft.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 22/7/2569 BE.
//
import Foundation
import CoreLocation

// MARK: - Draft (ยังไม่ใช่ SwiftData Trip)
struct NewTripDraft: Equatable {
    
    var photoData: [Data] = []
    
    // Step 2
    var title: String = ""
    var country: String = ""
    var date: Date = .now
    var notes: String = ""
    var memories: String = ""
    
    // Step 3
    var latitude: Double?
    var longitude: Double?
    var locationName: String = ""
    
    var hasLocation: Bool {
        latitude != nil && longitude != nil && !locationName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var coordinate: CLLocationCoordinate2D? {
        guard let latitude, let longitude else { return nil }
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    /// สร้าง SwiftData Trip จาก draft — ยังไม่ insert
    func makeTrip() throws -> Trip {
        guard hasLocation,
              let latitude,
              let longitude else {
            throw NewTripSaveError.incomplete
        }
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedCountry = country.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty, !trimmedCountry.isEmpty, !photoData.isEmpty else {
            throw NewTripSaveError.incomplete
        }
        return Trip(
            title: trimmedTitle,
            country: trimmedCountry,
            date: date,
            notes: notes,
            memories: memories,
            isFavorite: false,
            locationName: locationName,
            photoData: photoData,
            latitude: latitude,
            longitude: longitude
        )
    }
}

