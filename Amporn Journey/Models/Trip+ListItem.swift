//
//  Trip+ListItem.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//

import Foundation
import Observation
import CoreLocation

/// แถวสำหรับ UI list — แยกจาก SwiftData `@Model Trip`
/// ทีหลัง map จาก Trip จริงได้โดยไม่ผูก View กับ persistence โดยตรง
struct TripListItem: Identifiable, Hashable {
    let id: UUID
    var title: String
    var country: String
    var date: Date
    var isFavorite: Bool
    var thumbnailSystemName: String // MVP: ชื่อ SF Symbol / ทีหลังเป็น photo Data หรือ URL
    var latitude: Double
    var longitude: Double
    var locationName: String
    var notes: String
    var memories: String
    var photoCount: Int
    var photosData: [Data] = []
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

extension Trip {
    func toListItem() -> TripListItem {
        TripListItem(
            id: id,
            title: title,
            country: country,
            date: date,
            isFavorite: isFavorite,
            thumbnailSystemName: "photo",
            latitude: latitude,
            longitude: longitude,
            locationName: locationName,
            notes: notes,
            memories: memories,
            photoCount: photoData.count,
            photosData: photoData
        )
    }
}
