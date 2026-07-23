//
//  DiaryViewModel..swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import Foundation
import Observation
import SwiftData

@Observable
final class DiaryViewModel {
    var filter: DiaryFilter = .all
    private(set) var allItems: [TripListItem] = []

    var sections: [DiaryMonthSection] {
        let filtered: [TripListItem]
        switch filter {
        case .all:
            filtered = allItems
        case .favorites:
            filtered = allItems.filter(\.isFavorite)
        }

        let grouped = Dictionary(grouping: filtered) { item in
            AppDateFormat.monthYear(item.date)
        }

        return grouped.map { key, items in
            let sortedItems = items.sorted { $0.date > $1.date }
            let sortDate = sortedItems.first?.date ?? .distantPast
            return DiaryMonthSection(
                id: key,
                title: key,
                items: sortedItems,
                sortDate: sortDate
            )
        }
        .sorted { $0.sortDate > $1.sortDate }
    }

    var isEmpty: Bool {
        sections.isEmpty
    }

    func reload(from context: ModelContext) {
        let descriptor = FetchDescriptor<Trip>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        do {
            allItems = try context.fetch(descriptor).map { $0.toListItem() }
        } catch {
            allItems = []
            print("Diary reload failed:", error)
        }
    }
}
