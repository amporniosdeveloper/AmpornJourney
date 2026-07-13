//
//  DiaryEntry.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//

import Foundation
import SwiftData

@Model
final class DiaryEntry {
    var date: Date
    var content: String
    var trip: Trip?
    
    init(
        date: Date = .now,
        content: String,
        trip: Trip? = nil
    ) {
        self.date = date
        self.content = content
        self.trip = trip
    }
}
