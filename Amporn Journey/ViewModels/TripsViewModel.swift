//
//  TripsViewModel.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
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
    // ↓ ใหม่สำหรับ Detail
    var locationName: String      // เช่น Fujikawaguchiko, Yamanashi
    var notes: String
    var memories: String
    var photoCount: Int           // UI "Photos (32)"
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

@Observable
final class TripsViewModel {
    var trips: [TripListItem] = TripListItem.mocks
    var searchText = ""
    var showFavoritesOnly = false
    var isSearchVisible = false
    
    // MARK: - Derived list (logic อยู่ ViewModel — View แค่เรนเดอร์)
    var filteredTrips: [TripListItem] {
        var result = trips
        
        if showFavoritesOnly {
            result = result.filter(\.isFavorite)
        }
        
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if !query.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(query)
                || $0.country.localizedCaseInsensitiveContains(query)
            }
        }
        
        return result.sorted { $0.date > $1.date }
    }
    
    func toggleFavorite(id: UUID) {
        guard let index = trips.firstIndex(where: { $0.id == id }) else { return }
        trips[index].isFavorite.toggle()
    }
    
    func toggleFavoritesFilter() {
        showFavoritesOnly.toggle()
    }
    
    func toggleSearchVisibility() {
        isSearchVisible.toggle()
        if !isSearchVisible {
            searchText = ""
        }
    }
    
    func deleteTrip(id: UUID) {
        trips.removeAll { $0.id == id }
    }

    func trip(id: UUID) -> TripListItem? {
        trips.first { $0.id == id }
    }
}

// MARK: - Mock seed (ลบทีหลังเมื่อต่อ SwiftData)
extension TripListItem {
    static let mocks: [TripListItem] = [
        .init(
            id: UUID(),
            title: "Mount Fuji",
            country: "Japan",
            date: date(2025, 1, 10),
            isFavorite: true,
            thumbnailSystemName: "mountain.2.fill",
            latitude: 35.3606,
            longitude: 138.7274,
            locationName: "Fujikawaguchiko, Yamanashi",
            notes: "ทริปนี้ประทับใจมาก วิวสวย อากาศดี อาหารอร่อย",
            memories: "เก็บความรู้สึกจากการเดินทางครั้งนี้ไว้ตลอดไป",
            photoCount: 32
        ),
        .init(
            id: UUID(),
            title: "Prague",
            country: "Czech Republic",
            date: date(2024, 10, 5),
            isFavorite: false,
            thumbnailSystemName: "building.columns.fill",
            latitude: 50.0755,
            longitude: 14.4378,
            locationName: "Old Town, Prague",
            notes: "เมืองสวย เดินสนุก สถาปัตยกรรมคลาสสิกมาก",
            memories: "ชอบบรรยากาศเมืองเก่าและแสงตอนเย็น",
            photoCount: 18
        ),
        .init(
            id: UUID(),
            title: "Finland",
            country: "Finland",
            date: date(2024, 7, 20),
            isFavorite: true,
            thumbnailSystemName: "snowflake",
            latitude: 60.1699,
            longitude: 24.9384,
            locationName: "Helsinki, Finland",
            notes: "อากาศดี เมืองสงบ และวิวธรรมชาติสวยมาก",
            memories: "เป็นทริปที่รู้สึกพักใจและผ่อนคลายที่สุด",
            photoCount: 24
        ),
    ]
    
    private static func date(_ y: Int, _ m: Int, _ d: Int) -> Date {
        Calendar.current.date(from: DateComponents(year: y, month: m, day: d)) ?? .now
    }
}
