//
//  DiaryTimelineRow.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//

import SwiftUI

struct DiaryTimelineRow: View {
    let item: TripListItem

    private let thumbSize: CGFloat = 56
    private let thumbCorner: CGFloat = 8
    private let maxVisiblePhotos = 4

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(item.title)
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.Colors.textPrimary)

            Text(snippet)
                .font(AppTheme.Typography.subtitle)
                .foregroundStyle(AppTheme.Colors.textSecondary)
                .lineLimit(2)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    if item.photosData.isEmpty {
                        ForEach(0..<min(maxVisiblePhotos, max(item.photoCount, 1)), id: \.self) { _ in
                            TripThumbnailView(
                                photosData: [],
                                fallbackSystemName: item.thumbnailSystemName,
                                width: thumbSize,
                                height: thumbSize,
                                cornerRadius: thumbCorner,
                                showsBorder: false
                            )
                        }
                    } else {
                        ForEach(Array(item.photosData.prefix(maxVisiblePhotos).enumerated()), id: \.offset) { _, data in
                            TripThumbnailView(
                                photosData: [data],
                                fallbackSystemName: item.thumbnailSystemName,
                                width: thumbSize,
                                height: thumbSize,
                                cornerRadius: thumbCorner,
                                showsBorder: false
                            )
                        }
                    }
                }
            }
        }
    }

    private var snippet: String {
        let notes = item.notes.trimmingCharacters(in: .whitespacesAndNewlines)
        if !notes.isEmpty { return notes }
        let memories = item.memories.trimmingCharacters(in: .whitespacesAndNewlines)
        if !memories.isEmpty { return memories }
        return item.country
    }
}
