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

    func save(_ trip: Trip) throws {
        context.insert(trip)
        try context.save()
    }

    func fetchAll() throws -> [Trip] {
        let descriptor = FetchDescriptor<Trip>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        return try context.fetch(descriptor)
    }
}
