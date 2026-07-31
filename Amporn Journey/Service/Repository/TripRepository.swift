//
//  TripRepository.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//

import Foundation
import SwiftData

struct TripRepository {
    let context: ModelContext

    func save(_ trip: Trip, for user: User) throws {
        trip.user = user
        context.insert(trip)
        try context.save()
    }
    
    func fetchTrips(for user: User) -> [Trip] {
        (user.trips ?? []).sorted { $0.date > $1.date }
    }

//    func fetchAll() throws -> [Trip] {
//        let descriptor = FetchDescriptor<Trip>(
//            sortBy: [SortDescriptor(\.date, order: .reverse)]
//        )
//        return try context.fetch(descriptor)
//    }
    
    func update(id tripID: UUID, with editDraft: EditTripDraft) throws {
        var descriptor = FetchDescriptor<Trip>(
            predicate: #Predicate { $0.id == tripID }
        )
        descriptor.fetchLimit = 1

        guard let storedTrip = try context.fetch(descriptor).first else {
            throw TripUpdateError.notFound
        }

        storedTrip.title = editDraft.title.trimmingCharacters(in: .whitespacesAndNewlines)
        storedTrip.country = editDraft.country.trimmingCharacters(in: .whitespacesAndNewlines)
        storedTrip.date = editDraft.date
        storedTrip.notes = editDraft.notes.trimmingCharacters(in: .whitespacesAndNewlines)
        storedTrip.memories = editDraft.memories.trimmingCharacters(in: .whitespacesAndNewlines)
        storedTrip.isFavorite = editDraft.isFavorite
        storedTrip.photoData = editDraft.photosData

        try context.save()
    }
}
