//
//  EditTripDraft.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 25/7/2569 BE.
//
import Foundation

struct EditTripDraft: Equatable {
    let id: UUID
    var title: String
    var country: String
    var date: Date
    var notes: String
    var memories: String
    var isFavorite: Bool
    var photosData: [Data]

    init(from item: TripListItem) {
        id = item.id
        title = item.title
        country = item.country
        date = item.date
        notes = item.notes
        memories = item.memories
        isFavorite = item.isFavorite
        photosData = item.photosData
    }
}

