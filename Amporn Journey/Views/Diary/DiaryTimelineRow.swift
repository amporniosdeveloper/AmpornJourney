//
//  DiaryTimelineRow.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import SwiftUI
import UIKit

struct DiaryTimelineRow: View {
    let item: TripListItem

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
                    ForEach(Array(item.photosData.prefix(4).enumerated()), id: \.offset) { _, data in
                        thumb(data)
                    }

                    // ถ้ายังไม่มีรูป — โชว์ placeholder ตามจำนวนเล็กน้อย
                    if item.photosData.isEmpty {
                        ForEach(0..<min(4, max(item.photoCount, 1)), id: \.self) { _ in
                            RoundedRectangle(cornerRadius: 8)
                                .fill(AppTheme.Colors.background)
                                .frame(width: 56, height: 56)
                                .overlay {
                                    Image(systemName: item.thumbnailSystemName)
                                        .foregroundStyle(AppTheme.Colors.accent.opacity(0.5))
                                }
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

    private func thumb(_ data: Data) -> some View {
        Group {
            if let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                AppTheme.Colors.background
            }
        }
        .frame(width: 56, height: 56)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
