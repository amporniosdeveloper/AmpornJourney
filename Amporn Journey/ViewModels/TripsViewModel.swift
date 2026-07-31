//
//  TripsViewModel.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import Foundation
import Observation
import SwiftData

@Observable
final class TripsViewModel {
    var trips: [TripListItem] = []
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
    
    func trip(id: UUID) -> TripListItem? {
        trips.first { $0.id == id }
    }
    
    func reload(from context: ModelContext, sessionUserID: String?) {
        guard let sessionUserID, !sessionUserID.isEmpty else {
            trips = []
            return
        }
        do {
            let userRepository = UserRepository(context: context)
            guard let user = try userRepository.fetchBySessionID(sessionUserID) else {
                trips = []
                return
            }
            let tripRepository = TripRepository(context: context)
            trips = tripRepository.fetchTrips(for: user).map { $0.toListItem() }
        } catch {
            trips = []
            print("Failed to fetch trips:", error)
        }
    }

    func addTrip(_ item: TripListItem) {
        trips.insert(item, at: 0)
    }

    func deleteTrip(id: UUID, context: ModelContext) {
        trips.removeAll { $0.id == id }

        let targetID = id
        var descriptor = FetchDescriptor<Trip>(
            predicate: #Predicate { $0.id == targetID }
        )
        descriptor.fetchLimit = 1

        if let trip = try? context.fetch(descriptor).first {
            context.delete(trip)
            try? context.save()
        }
    }
}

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
    
    private static func date(_ year: Int, _ month: Int, _ day: Int) -> Date {
        Calendar.current.date(from: DateComponents(year: year, month: month, day: day)) ?? .now
    }
}
