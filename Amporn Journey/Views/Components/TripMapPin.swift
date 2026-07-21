//
//  TripMapPin.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 21/7/2569 BE.
//
import SwiftUI

struct TripMapPin: View {
    let item: TripListItem
    var onFavoriteTap: () -> Void

    var body: some View {
        VStack(spacing: 6) {
            VStack(spacing: 6) {
                
                RoundedRectangle(cornerRadius: 8)
                    .fill(AppTheme.Colors.background)
                    .frame(width: 72, height: 48)
                    .overlay {
                        Image(systemName: item.thumbnailSystemName)
                            .foregroundStyle(AppTheme.Colors.accent)
                    }

                Text(item.country)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                    .lineLimit(1)

                Button(action: onFavoriteTap) {
                    Image(systemName: item.isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 12))
                        .foregroundStyle(AppTheme.Colors.accent)
                }
                .buttonStyle(.plain)
            }
            .padding(8)
            .background(AppTheme.Colors.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.12), radius: 4, y: 2)

            // จุดปักลงแผนที่
            Circle()
                .fill(AppTheme.Colors.accent)
                .frame(width: 8, height: 8)
        }
    }
}
