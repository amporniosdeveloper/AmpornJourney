//
//  TripCard.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 20/7/2569 BE.
//

import SwiftUI

struct TripCard: View {
    let item: TripListItem
    var onFavoriteTap: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            // Thumbnail — MVP ใช้ SF Symbol ในกรอบ; ทีหลัง Image(uiImage:)
            RoundedRectangle(cornerRadius: 12)
                .fill(AppTheme.Colors.fieldBackground)
                .frame(width: 72, height: 72)
                .overlay {
                    Image(systemName: item.thumbnailSystemName)
                        .font(.system(size: 28))
                        .foregroundStyle(AppTheme.Colors.accent)
                }
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(AppTheme.Typography.button)
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                    .lineLimit(1)

                Text(item.country)
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                    .lineLimit(1)

                HStack(spacing: 4) {
                    Image(systemName: "calendar")
                        .font(.system(size: 12))
                    Text(AppDateFormat.monthYear(item.date))
                        .font(AppTheme.Typography.link)
                }
                .foregroundStyle(AppTheme.Colors.textSecondary)
            }

            Spacer(minLength: 8)

            Button(action: onFavoriteTap) {
                Image(systemName: item.isFavorite ? "heart.fill" : "heart")
                    .font(.system(size: 20))
                    .foregroundStyle(
                        item.isFavorite
                            ? AppTheme.Colors.accent
                            : AppTheme.Colors.textSecondary
                    )
            }
            .buttonStyle(.plain)
            .accessibilityLabel(item.isFavorite ? "Remove from favorites" : "Add to favorites")
        }
        .padding(12)
        .background(AppTheme.Colors.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.button)
                .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
        )
    }
}
